require 'test_helper'

class DistinctOnTest < ActiveSupport::TestCase

  test '::distinct_on(column)' do
    assert_sql(<<~SQL, Property.distinct_on(:name))
      SELECT DISTINCT ON ( "properties"."name" ) "properties".* FROM "properties"
    SQL
  end

  test '::uniq_on(column)' do
    assert_sql(<<~SQL, Property.uniq_on(:name))
      SELECT DISTINCT ON ( "properties"."name" ) "properties".* FROM "properties"
    SQL
  end

  test 'relation.uniq_on(column)' do
    assert_sql(<<~SQL, Property.where(id: 1).uniq_on(:name))
      SELECT DISTINCT ON ( "properties"."name" ) "properties".* FROM "properties" WHERE "properties"."id" = 1
    SQL
  end

  test '::distinct_on works without Relation#klass' do
    # Rails' own test suite removes Relation#klass so nothing depends on it.
    ActiveRecord::Relation.alias_method(:__klass_for_test, :klass)
    ActiveRecord::Relation.remove_method(:klass)
    assert_sql(<<~SQL, Property.distinct_on(:name))
      SELECT DISTINCT ON ( "properties"."name" ) "properties".* FROM "properties"
    SQL
  ensure
    ActiveRecord::Relation.alias_method(:klass, :__klass_for_test)
    ActiveRecord::Relation.remove_method(:__klass_for_test)
  end

end
