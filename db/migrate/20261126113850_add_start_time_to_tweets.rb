class AddStartTimeToTweets < ActiveRecord::Migration[8.1]
  def change
    add_column :tweets, :start_time, :datetime unless column_exists?(:tweets, :start_time)
  end
end
