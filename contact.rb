# Contact class  
  # has a name, email, phone, notes, and a set of tags. 
  # knows how to display itself and how to check whether it matches a search query

class Contact
  attr_reader :name, :email, :phone, :tags, :notes

  def initialize(name:, email:, phone:, tags: [], notes: [])
    @name = name 
    @email = email 
    @phone = phone 
    @notes = notes 
    @tags = tags
  end

  def to_h
    { "name" => name, "email" => email, "phone" => phone, "notes" => notes, "tags" => tags }
  end

  def self.from_h(hash)
    new(
      name: hash["name"],
      email: hash["email"],
      phone: hash["phone"],
      notes: hash["notes"],
      tags: hash["tags"]
    )
  end

  def matches?(query)
    q = query.to_s.downcase
    return false if q.empty?
    
    name.to_s.downcase.include?(q) ||
      email.to_s.downcase.include?(q) ||
      notes.any? { |note| note.to_s.downcase.include?(q) }
  end

  def edit_name(new_name)
    @name = new_name
  end

  def edit_email(new_email)
    @email = new_email
  end
 
  def edit_phone(new_phone)
    @phone = new_phone
  end

  def add_tag(tag)
    @tags << tag
  end

  def delete_tag(tag)
    @tags.delete(tag)
  end

  def see_notes
    "Notes:\n#{notes.join("\n")}" # NOTE: to see this \n output properly, use puts instead of p 
  end

  def to_s
    tags_display = "Tags: #{tags.join", "}" unless tags.length == 0 
     "Name: #{name}, Email: #{email}, Phone: #{phone} - Contains #{notes.length} notes, #{tags_display}"
  end
end



