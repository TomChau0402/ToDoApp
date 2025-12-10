//
//  ContentView.swift


import SwiftUI
import Combine

struct ContentView: View {
    @State private var taskGroups: TaskGroup.sampleData // See mockData
    @State private var selectedGroup: TaskGroup? //Selected group
    @State private var columnVisibility: NavigationSplitViewVisibility = .all
    
    var body: some View {
        NavigationSplitView(columnVisibility: $columnVisibility) {
            
            //SIDEBAR
            List(selection: $selectedGroup) {
                ForEach(taskGroups) {group in
                    NavigationLink(value: group) {
                        Label(group.title, systemImage: group.symbolName)
                    }
                }
            }
            .navigationTitle(Text("ToDo APP")
                .listStyle(.sidebar)
        } detail : {
            if let group = selectedGroup {
                if let index = taskGroups.firstIndex(where: { $0.id == group.id }) {
                    TaskGroupDetailView(groups: $taskGroups[index])
                }
            } else {
                ContentUnavailableView("Select a Group", systemImage: "sidebar.left")
            }
        }
    }
    
}
