//
//  ContentView.swift
//  Noter
//
//  Created by Yash on 29/08/25.
//

import SwiftUI

struct NotesListView: View {
    
    // @StateObject creates and keeps alive our ViewModel for this view's lifecycle.
    @StateObject private var viewModel = NotesViewModel()
    
    
    // State to control the presentation of the editor sheet
    @State private var isShowingEditor = false
    @State private var noteToEdit:Note?
    
    
    
    var body: some View {
      
        NavigationView{
            List{
                ForEach($viewModel.notes) { $note in
                    NavigationLink(destination: NoteEditorView(note: $note, viewModel: viewModel)) {
                        VStack(alignment: .leading){
                            Text(note.title)
                                .font(.headline)
                            Text(note.content)
                                .font(.subheadline)
                                .lineLimit(2)
                                .foregroundColor(.secondary)
                            Text(note.date, style: .date)
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                    }
                    
                }
                .onDelete(perform: viewModel.deleteNote)
            }
            .navigationTitle("My Notes")
            .toolbar{
                ToolbarItem(placement:.navigationBarLeading){
                    EditButton()
                }
                
                ToolbarItem(placement: .navigationBarTrailing){
                    Button(action:{
                        isShowingEditor = true
                    }){
                        Image(systemName: "plus")
                    }
                }
            }
        }
        .sheet(isPresented: $isShowingEditor){
            NoteEditorView(viewModel: viewModel)
        }
        
    }
}

#Preview {
    NotesListView()
}
