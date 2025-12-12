//
//  ContentView.swift


import SwiftUI
import Combine


struct ContentView: View {
    @State private var taskGroup = TaskGroup.sampleData // See mockData
    @State private var selectedGroup: TaskGroup? //Selected group
    @State private var columnVisibility: NavigationSplitViewVisibility = .all
    @State private var isShowingAddGroup: Bool = false
    
    var body: some View {
        NavigationSplitView(columnVisibility: $columnVisibility) {
            
            //SIDEBAR
            List(selection: $selectedGroup) {
                ForEach(taskGroup) {group in
                    NavigationLink(value: group) {
                        Label(group.title, systemImage: group.symbolName)
                    }
                }
            }
            .navigationTitle(Text( "ToDo APP"))
            .listStyle(.sidebar)
            .toolbar {
                Button {
                    isShowingAddGroup = true
                } label: {
                    Image(systemName: "plus")
                }
                }
            
        } detail : {
            if let group = selectedGroup {
                if let index = taskGroup.firstIndex(where: { $0.id == group.id }) {
                    TaskGroupDetailView(groups: $taskGroup[index])
                }
            } else {
                ContentUnavailableView("Select a Group", systemImage: "sidebar.left")
            }
        }
        .sheet(isPresented: $isShowingAddGroup) {
            NewGroupView { newGroup in
                taskGroup.append(newGroup)
                selectedGroup = newGroup //automatcally showed up the deltails of new group
            }
        }
    }
    
}
