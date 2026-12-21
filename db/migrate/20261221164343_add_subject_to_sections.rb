class AddSubjectToSections < ActiveRecord::Migration[8.1]
  def up
    unless column_exists?(:sections, :subject_id)
      add_reference :sections, :subject, null: true, foreign_key: false
    end

    change_column_null :sections, :subject_id, true

    execute "UPDATE sections SET subject_id = NULL WHERE subject_id = 0"

    add_index :sections, :subject_id unless index_exists?(:sections, :subject_id)

    add_foreign_key :sections, :subjects unless foreign_key_exists?(:sections, :subjects)
  end

  def down
    remove_foreign_key :sections, :subjects if foreign_key_exists?(:sections, :subjects)
    remove_index :sections, :subject_id if index_exists?(:sections, :subject_id)
    remove_column :sections, :subject_id if column_exists?(:sections, :subject_id)
  end
end
