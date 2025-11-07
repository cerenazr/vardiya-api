u = User.find_or_create_by!(email: "admin@example.com") do |x|
  x.full_name = "Admin"
  x.role = "admin"
  x.password = "password123"
  x.password_confirmation = "password123"
end

s = Shift.find_or_create_by!(title: "Sabah") do |x|
  x.location = "Merkez"
  x.starts_at = Time.zone.now.change(hour: 9)
  x.ends_at   = Time.zone.now.change(hour: 17)
  x.notes = "Varsayılan vardiya"
end

ShiftAssignment.find_or_create_by!(user: u, shift: s) do |x|
  x.assigned_by_id = u.id
end
