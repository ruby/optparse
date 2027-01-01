# frozen_string_literal: false
require 'test/unit'
require 'optparse'

class TestOptionParserBashCompletion < Test::Unit::TestCase
  def setup
    @opt = OptionParser.new
    @opt.define("-z", "zzz") {}
    @opt.define("--foo") {}
    @opt.define("--bar=BAR") {}
    @opt.define("--for=TYPE", [:hello, :help, :zot]) {}
  end

  def test_empty
    assert_equal([], @opt.candidate(""))
  end

  def test_one_hyphen
    assert_equal(%w[-z --foo --bar= --for=], @opt.candidate("-"))
  end

  def test_two_hyphen
    assert_equal(%w[--foo --bar= --for=], @opt.candidate("--"))
  end

  def test_long_f
    assert_equal(%w[--foo --for=], @opt.candidate("--f"))
  end

  def test_long_for_option
    assert_equal(%w[--for=], @opt.candidate("--for"))
  end

  def test_long_for_option_args
    assert_equal(%w[hello help zot], @opt.candidate("--for="))
  end

  def test_long_for_option_complete
    assert_equal(%w[hello help], @opt.candidate("--for=h"))
  end

  def test_case_sensitive
    @opt.define("-Z") {}
    assert_equal(%w[-z], @opt.candidate("-z"))
  end

  def test_negatable
    @opt.define("--[no-]verbose") {}
    @opt.define("--[no-]color=WHEN") {}
    assert_equal(%w[--verbose], @opt.candidate("--verb"))
    assert_equal(%w[--no-verbose --no-color], @opt.candidate("--no-"))
    assert_equal(%w[--color=], @opt.candidate("--col"))
    assert_not_include(@opt.candidate("--"), "--[no-]verbose")
  end
end
