//
//  TaskGroupDetailView.swift
//  ToDoApp
import SwiftUI

struct TaskGroupDetailView: View {
    @Binding var groups: TaskGroup
    @Environment(\.horizontalSizeClass) var sizeClass
    var body: some View {
        VStack {
            if sizeClass == .regular {
                GroupStatsView(task: groups.tasks)
                    .padding(.top)
                
            }
            List {
                ForEach($groups.tasks) {$task in
                    HStack {
                        Image(systemName: task.isCompleted ? "checkmark.circl;e.fill": "circle")
                            .foregroundStyle(task.isCompleted ? .cyan: .gray)
                            .onTapGesture {
                                withAnimation {
                                    task.isCompleted.toggle()
                                }
                            }
                        TextField("Task Title", text: $task.title)
                            .strikethrough(task.isCompleted)
                        
                    }
                }
                .onDelete { index in
                    groups.tasks.remove(atOffsets: index)
                }
            }
        }
        .navigationTitle(groups.title)
        .toolbar {
            Button("Add Task") {
                withAnimation {
                    groups.tasks.append(TaskItem(title: ""))
                }
            }
        }
    }
}
