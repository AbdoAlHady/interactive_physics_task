import 'package:flutter/material.dart';
import 'package:interactive_physics_task/item_model.dart';

class Task extends StatefulWidget {
  const Task({super.key});

  @override
  State<Task> createState() => _TaskState();
}

class _TaskState extends State<Task> {
  final List<ItemModel> items = [
    ItemModel(data: "red", color: Colors.red),
    ItemModel(data: "blue", color: Colors.blue),
    ItemModel(data: "green", color: Colors.green),
  ];

  List<ItemModel> acceptedItems = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Drag & Drop Task"), centerTitle: true),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: SizedBox(height: 80)),
            SliverToBoxAdapter(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: items
                    .map((item) => _buildDraggableCircle(item))
                    .toList(),
              ),
            ),
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 40),
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: items
                        .map((item) => _buildDragTarget(item))
                        .toList(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRectangle(
    Color color,
    bool isHaveCircle, [
    bool candidateData = false,
  ]) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      height: 100,
      width: 100,
      decoration: BoxDecoration(
        border: Border.all(color: color, width: 2),
        borderRadius: BorderRadius.circular(10),
        color: isHaveCircle ? color : color.withAlpha(100),
      ),
      child: Center(
        child: candidateData
            ? Icon(Icons.arrow_downward, color: Colors.white60)
            : isHaveCircle
            ? Icon(Icons.check, color: Colors.white)
            : null,
      ),
    );
  }

  Widget _buildDragTarget(ItemModel item) {
    return DragTarget<ItemModel>(
      onWillAcceptWithDetails: (details) {
        return true;
      },
      onAcceptWithDetails: (data) {
        if (data.data.data != item.data) return;
        setState(() {
          acceptedItems.add(data.data);
        });
      },

      builder: (context, candidateData, rejectedData) {
        final isHaveCircle = acceptedItems.contains(item);
        return _buildRectangle(
          item.color,
          isHaveCircle,
          candidateData.isNotEmpty,
        );
      },
    );
  }

  Container _buildCircle(Color color) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
  }

  Widget _buildDraggableCircle(ItemModel item) {
    return Draggable<ItemModel>(
      data: item,
      feedback: _buildCircle(item.color),
      childWhenDragging: _buildCircle(item.color.withAlpha(128)),
      child: _buildCircle(item.color),
    );
  }
}
