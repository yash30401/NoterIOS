//
//  NoteEditorView.swift
//  Noter
//
//  Created by Yash on 01/09/25.
//

import SwiftUI

struct NoteEditorView: View {
    
    
    // Binding to a note, used when editing an existing note.
    @Binding var note:Note
    
    // The ViewModel to call save/update functions.
    @ObservedObject var viewModel: NotesViewModel
    
    // Enviornment Property to dismiss the view
    @Environment(\.dismiss) var dismiss
    
    // Local state for the titlte and content text fields.
    @State private var title:String
    @State private var content:String
    
    // We have two initializers to handle both "add" and "edit" modes.
    
    init(note:Binding<Note>, viewModel:NotesViewModel){
        self._note = note
        self.viewModel = viewModel
        
        // Initialize the local state with the existing note's data
        _title = State(initialValue: note.wrappedValue.title)
        _content = State(initialValue: note.wrappedValue.content)
        
    }
    
    // Initializer for "Add" mode
    init(viewModel: NotesViewModel){
        // For adding a new note, we create a temporary empty note.
        let tempNote = Note(id:UUID(), title:"",content:"",date:Date())
        self._note = .constant(tempNote)
        self.viewModel = viewModel
        _title = State(initialValue: "")
        _content = State(initialValue: "")
    }
    
    var body: some View {
           NavigationView {
               Form {
                   Section(header: Text("Title")) {
                       TextField("Enter title", text: $title)
                   }
                   
                   Section(header: Text("Content")) {
                       // TextEditor is used for multi-line text input.
                       TextEditor(text: $content)
                           .frame(height: 300)
                   }
               }
               .navigationTitle(note.title.isEmpty ? "New Note" : "Edit Note")
               .navigationBarTitleDisplayMode(.inline)
               .toolbar {
                   ToolbarItem(placement: .navigationBarLeading) {
                       Button("Cancel") {
                           dismiss()
                       }
                   }
                   ToolbarItem(placement: .navigationBarTrailing) {
                       Button("Save") {
                           saveNote()
                           dismiss()
                       }
                       // Disable the save button if the title is empty
                       .disabled(title.isEmpty)
                   }
               }
           }
       }
    
    private func saveNote() {
         // Check if we are editing an existing note by looking for it in the ViewModel
         if let index = viewModel.notes.firstIndex(where: { $0.id == note.id }) {
             // It's an existing note, so update it.
             var updatedNote = viewModel.notes[index]
             updatedNote.title = title
             updatedNote.content = content
             updatedNote.date = Date() // Update the date to the modification date
             viewModel.updateNote(updatedNote)
         } else {
             // It's a new note, so add it.
             viewModel.addNote(title: title, content: content)
         }
     }
}

#Preview {
    NoteEditorView(viewModel: NotesViewModel())
}
