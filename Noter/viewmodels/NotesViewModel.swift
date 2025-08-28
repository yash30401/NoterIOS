//
//  NotesViewModel.swift
//  Noter
//
//  Created by Yash on 29/08/25.
//

import Foundation

// This is our ViewModel. It's an ObservableObject so the UI can watch for changes.
class NotesViewModel:ObservableObject{
    
    // @Published tells the UI to refresh whenever this array changes.
    @Published var notes: [Note] = []
    
    // Key for saving and loading from UserDefaults
       private let userDefaultsKey = "savedNotes"
    
    
    init() {
        loadNotes()
    }
    
    func addNote(title:String, content:String){
        let newNote = Note(id: UUID(), title: title, content: content, date: Date())
        notes.append(newNote)
        saveNotes()
    }
    
    func updateNote(_ note:Note){
        // Find the index of the note to update
        if let index = notes.firstIndex(where: {$0.id == note.id}){
            notes[index] = note
            saveNotes()
        }
    }
    
    func deleteNote(at offset: IndexSet){
        notes.remove(atOffsets: offset)
        saveNotes()
    }
    
    private func saveNotes(){
        // Use JSONEncoder to convert the 'notes' array to data
        if let encodedData = try? JSONEncoder().encode(notes){
            // Save the data to UserDefaults
            UserDefaults.standard.set(encodedData, forKey: userDefaultsKey)
        }
    }
    
    private func loadNotes(){
        // Check if there is data in UserDefaults for our key
        if let savedData = UserDefaults.standard.data(forKey: userDefaultsKey){
            // Use JSONDecoder to convert the data back to an array of 'Note'
            if let decodedNotes = try? JSONDecoder().decode([Note].self, from: savedData){
                self.notes = decodedNotes
            }
        }
    }
}
