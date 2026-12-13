class AddCompletedToTweets < ActiveRecord::Migration[8.1]
  def change
    add_column :tweets, :completed, :boolean, default: false
  end
end
