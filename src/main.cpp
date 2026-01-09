#include <iostream>
#include <fstream>
#include <string>

// ANTLR Runtime
#include "antlr4-runtime.h"
#include "SysYLexer.h"
#include "SysYParser.h"

// 您的核心代码
#include "IRGenerator.h"

using namespace antlr4;

int main(int argc, const char *argv[]) {
  if (argc < 3) {
    std::cerr << "Usage: ./compiler <input-file>.sy <output-file>.ll" << std::endl;
    return 1;
  }

  std::string inputFilePath = argv[1];
  std::string outputFilePath = argv[2];

  try {
      // 1. 读取输入文件
      std::ifstream is;
      is.open(inputFilePath);
      if (!is.is_open()) {
          std::cerr << "Error: Could not open input file " << inputFilePath << std::endl;
          return 1;
      }
      ANTLRInputStream input(is);

      // 2. 词法分析
      SysYLexer lexer(&input);
      CommonTokenStream tokens(&lexer);

      // 3. 语法分析，生成 Parse Tree
      SysYParser parser(&tokens);
      SysYParser::CompUnitContext* tree = parser.compUnit();

      // 4. IR 生成
      IRGenerator irGenerator;
      irGenerator.visitCompUnit(tree);

      // 5. 输出 IR
      std::ofstream os(outputFilePath);
      if (os.is_open()) {
          irGenerator.dump(os); 
          os.close();
      } else {
          std::cerr << "Error: Could not open output file " << outputFilePath << std::endl;
          return 1;
      }

  } catch (const std::runtime_error& e) {
      std::cerr << "Compiler Error: " << e.what() << std::endl;
      return 1;
  } catch (const std::exception& e) {
      std::cerr << "Unexpected Error: " << e.what() << std::endl;
      return 1;
  }

  return 0;
}