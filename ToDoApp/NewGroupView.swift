//
//  NewGroupView.swift
//  ToDoApp
//
import SwiftUI
import Combine

struct NewGroupView: View {
    @Environment(\.dismiss) var dismiss
    @State private var groupName: String = ""
    @State private var selectedIcon = "list.bullet"
    
    let icons = ["list.bullet", "book", "person", "flag", "tray.fill", "pencil.and.outline"]
    
    var onSave: (TaskGroup) -> Void
    
    var body: some View {
        NavigationView {
            Form {
                Section("Group Name") {
                    TextField("Insert the name of your group", text: $groupName )
                }
                Section("Select Icon") {
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 40))]) {
                        ForEach(icons, id: \.self) { icon in
                            Image(systemName: icon)
                            //Add UI design
                                .frame(width: 40, height: 40)
                                .background(selectedIcon == icon ? Color.cyan : Color.gray)
                                .onTapGesture {
                                    selectedIcon = icon
                                }
                        }
                    }
                    .padding(.vertical)
                }
            }
            .navigationTitle("New Group Creator")
            .toolbar{
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        let newGroup = TaskGroup(title: groupName, symbolName: selectedIcon, tasks: [])
                        onSave(newGroup)
                        dismiss()
                    }
                }
            }
        }
    }
}
            
