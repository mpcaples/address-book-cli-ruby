require 'json'

# Contact Book: a collection of contacts. Handles searching, tagging, and (de)serialization from disk.

class ContactBook
 include Enumerable 

 def initialize(contacts)
  @contacts = contacts
 end

 def each(&block)
  @contacts.each(&block)
 end

 # TODO: split out the below save and load data methods and then add to ContactBook class so they are organized where they are used 

 def save(path = "contacts.json")
   File.write(path, JSON.generate(map(&:to_h)))
 end

 def self.load(path = "contacts.json")
   return new([]) unless File.exist?(path)
   contacts = JSON.parse(File.read(path)).map {|contact| Contact.from_h(contact)}
   new(contacts)
 end

 def find_contact(name)
   find { |contact| contact.name == name }
 end

 def search_for(query)
  select { |contact| contact.matches?(query) }
 end

 def add_contact(contact)
   @contacts << contact 
   self
 end

 def edit_contact(name, new_name, new_email, new_phone)
  contact = find_contact(name)
  contact.edit_name(new_name) unless new_name == ''
  contact.edit_email(new_email) unless new_email == ''
  contact.edit_phone(new_phone) unless new_phone == ''
  self
 end

 def add_note
 end

 def delete_note
 end

 def delete_contact(name)
   contact = find_contact(name)
   @contacts.delete(contact)
   self
 end

 def add_tag(name, tag)
  find_contact(name).add_tag(tag) 
  self
 end

 def untag(name, tag)
  contact = find_contact(name)
  if contact.nil?
    return false
  else 
    find_contact(name).delete_tag(tag) 
    self 
  end
 end

 def list 
  contact_lines = map(&:to_s).join("\n") # turn into a string first before interpolating 

  <<~TEXT
    -- You have #{count} contact#{if count > 1 then 's' else '' end}. They are: --
    #{contact_lines}
  TEXT
 end

end



