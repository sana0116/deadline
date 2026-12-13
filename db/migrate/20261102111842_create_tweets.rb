class CreateTweets < ActiveRecord::Migration[8.1]
  def change
    create_table :tweets do |t|
      t.string :name
      t.datetime :start_time

      t.timestamps
    end
  end
end
