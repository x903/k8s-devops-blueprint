import logging
import sys

# 配置日志记录，这在远程运维中极其关键，方便排查问题
logging.basicConfig(level=logging.INFO, format='%(asctime)s - %(levelname)s - %(message)s')

def optimize_resources(dry_run=True):
    """模拟检测空闲资源并清理的运维脚本"""
    try:
        logging.info("Starting resource optimization scan...")
        
        # 模拟获取云资源 API 数据
        resources = ["inst-001", "inst-002", "inst-003"]
        
        if not resources:
            logging.warning("No resources found to optimize.")
            return

        for res in resources:
            if dry_run:
                logging.info(f"[Dry-Run] Would terminate idle resource: {res}")
            else:
                # 实际执行逻辑写在这里
                logging.info(f"Successfully terminated resource: {res}")
                
    except Exception as e:
        logging.error(f"Failed to execute optimization: {str(e)}")
        sys.exit(1)

if __name__ == "__main__":
    # 可以在外部传入参数控制是否正式执行
    optimize_resources(dry_run=True)
