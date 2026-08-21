require_relative 'contact'
require_relative 'contact_book'

# Commands (read from stdin in a loop) - need methods for these 

# add	Prompts for each field interactively. Blank input skips optional fields.
# list	Lists all contacts with a brief representation.
# find <query>	Case-insensitive substring search across name, email, and notes.
# show <name>	Full details for a single contact.
# tag <name> <tag>	Add a tag to a contact.
# untag <name> <tag>	Remove a tag.
# by_tag <tag>	List contacts with that tag.
# edit <name>	Interactive re-prompt; blank input keeps the existing value.
# delete <name>	Removes a contact. Ask for confirmation (y/n).
# export <path>	Dumps all contacts to a human-readable text file at the given path.
# help	Lists commands.
# quit	Saves to JSON and exits.

loop do
  print "Type something (or 'quit' to exit): "

  # # Getting data back out of the JSON file 
  contact_book = ContactBook.load("contacts.json")

  input = gets
  break if input.nil? 

  
  command, *args = input.chomp.split(" ", 2)    # <-- splits input here
  next if command.nil? || command.empty?

  case command 
  when 'list'
    puts contact_book.list
  when 'show'
    name = args[0]
    puts contact_book.find_contact(name)
  when 'find'
    print "Search for: "  
    query = gets.chomp.strip
    matches = ContactBook.new(contact_book.search_for(query))
    puts matches.list
  when 'add'
    print "Name: "
    name = gets.chomp
    print "Email: "
    email = gets.chomp
    print "Phone (10 digits, no punctuation/formatting): "
    phone = gets.chomp 
    contact = Contact.new(name: name, email: email, phone: phone)
    contact_book.add_contact(contact)
    contact_book.save
  when 'edit'
    print 'Name: '
    name = gets.chomp.strip 
    if contact_book.find_contact(name).nil?
      puts 'No contact found with that name.'
    else 
      print 'Change Name to (leave blank to keep the same): '
      new_name = gets.chomp.strip
      print 'Change Email to (leave blank to keep the same): '
      new_email = gets.chomp.strip
      print 'Change Phone to (leave blank to keep the same): '
      new_phone = gets.chomp.strip
      contact_book.edit_contact(name, new_name, new_email, new_phone)
      contact_book.save
    end
  when 'tag'
    print 'Name: '
    name = gets.chomp.strip 
    print 'Tag: '
    tag = gets.chomp.strip 
    contact_book.add_tag(name, tag)
    contact_book.save
  when 'untag'
    print 'Name: '
    name = gets.chomp.strip
    if contact_book.find_contact(name).nil?
      puts "No contact found with that name."
    else
      contact_book.untag(name, tag)
      contact_book.save
    end
  when 'delete'
    print 'Name: '
    name = gets.chomp.strip 
    print "Are you sure you want to delete contact #{name}? Y/N"
    confirmed = true if gets.chomp.strip == 'Y'
    if confirmed 
      contact_book.delete_contact(name)
      contact_book.save
      print "#{name} has been deleted."
    end
  when 'help'
    text = <<~TEXT
              Available commands: 
              list - prints all contacts in your contact book 
              show <name> - prints full details for a single contact
              find <query> - searches for <query> across name, email, and notes
              add <name> <email> <phone> - adds contact with the provided details to your contact book 
              tag <name> <tag> - add a new <tag> to the contact with the provided <name> 
              untag <name> <tag> - remove a <tag> from the contact with the provided <name>
              export <filename>	- dumps all contacts to a human-readable text file at the given filename
              help - prints a list of all supported commands 
              quit - saves contact book and exits the program  
            TEXT
    print text  
  when 'export'
    print "Filename: "
    path = gets.chomp.strip.downcase
    textstring = contact_book.list
    File.write("#{path}.txt", textstring)
  when 'quit'
    contact_book.save
    break
  end
end

puts "have a nice life!"
