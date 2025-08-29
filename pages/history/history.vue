<template>
	<view class="container">
		<!-- 顶部标题栏 -->
		<view class="header">
			<text class="title">查看历史</text>
		</view>

		<!-- 历史记录列表 -->
		<view class="history-list">
			<view v-if="historyList.length === 0" class="empty-state">
				<view class="empty-icon">📋</view>
				<text class="empty-text">暂无历史记录</text>
				<text class="empty-desc">上传图片后，处理记录会显示在这里</text>
			</view>
			
			<view v-else>
				<view v-for="(item, index) in historyList" :key="index" class="history-item" @tap="viewDetail(item)">
					<view class="item-left">
						<image :src="item.thumbnail" mode="aspectFill" class="thumbnail"></image>
					</view>
					<view class="item-right">
						<view class="item-info">
							<text class="item-title">{{ item.title }}</text>
							<text class="item-time">{{ item.createTime }}</text>
							<text class="item-status" :class="getStatusClass(item.status)">{{ getStatusText(item.status) }}</text>
						</view>
						<view class="item-actions">
							<view class="action-btn" @tap.stop="downloadResult(item)">
								<text class="action-text">下载</text>
							</view>
							<view class="action-btn danger" @tap.stop="deleteItem(item, index)">
								<text class="action-text">删除</text>
							</view>
						</view>
					</view>
				</view>
			</view>
		</view>
	</view>
</template>

<script>
	export default {
		data() {
			return {
				historyList: [
					// 示例数据
					{
						id: 1,
						title: '美颜处理_20241201',
						thumbnail: 'https://via.placeholder.com/120x120/FF6B6B/FFFFFF?text=图片1',
						createTime: '2024-12-01 14:30',
						status: 'completed', // completed, processing, failed
						originalUrl: '',
						resultUrl: ''
					},
					{
						id: 2,
						title: '美颜处理_20241130',
						thumbnail: 'https://via.placeholder.com/120x120/4ECDC4/FFFFFF?text=图片2',
						createTime: '2024-11-30 09:15',
						status: 'completed',
						originalUrl: '',
						resultUrl: ''
					},
					{
						id: 3,
						title: '美颜处理_20241129',
						thumbnail: 'https://via.placeholder.com/120x120/45B7D1/FFFFFF?text=图片3',
						createTime: '2024-11-29 16:45',
						status: 'processing',
						originalUrl: '',
						resultUrl: ''
					}
				]
			}
		},
		onLoad() {
			this.loadHistoryData();
		},
		onShow() {
			// 页面显示时刷新数据
			this.loadHistoryData();
		},
		methods: {
			// 加载历史数据
			loadHistoryData() {
				// TODO: 从服务器或本地存储加载历史数据
				console.log('加载历史数据');
			},
			
			// 查看详情
			viewDetail(item) {
				console.log('查看详情:', item);
				uni.showToast({
					title: '详情功能待实现',
					icon: 'none'
				});
				// TODO: 跳转到详情页面
			},
			
			// 下载结果
			downloadResult(item) {
				console.log('下载结果:', item);
				if (item.status !== 'completed') {
					uni.showToast({
						title: '处理未完成，无法下载',
						icon: 'none'
					});
					return;
				}
				uni.showToast({
					title: '下载功能待实现',
					icon: 'none'
				});
				// TODO: 实现下载功能
			},
			
			// 删除记录
			deleteItem(item, index) {
				uni.showModal({
					title: '确认删除',
					content: '确定要删除这条记录吗？',
					success: (res) => {
						if (res.confirm) {
							this.historyList.splice(index, 1);
							uni.showToast({
								title: '删除成功',
								icon: 'success'
							});
							// TODO: 调用删除接口
						}
					}
				});
			},
			
			// 获取状态样式类名
			getStatusClass(status) {
				switch(status) {
					case 'completed':
						return 'status-completed';
					case 'processing':
						return 'status-processing';
					case 'failed':
						return 'status-failed';
					default:
						return '';
				}
			},
			
			// 获取状态文本
			getStatusText(status) {
				switch(status) {
					case 'completed':
						return '已完成';
					case 'processing':
						return '处理中';
					case 'failed':
						return '失败';
					default:
						return '未知';
				}
			}
		}
	}
</script>

<style scoped>
	.container {
		min-height: 100vh;
		background: #f5f5f5;
	}

	/* 顶部标题栏 */
	.header {
		background: #FFFFFF;
		padding: 20rpx 40rpx;
		padding-top: calc(var(--status-bar-height) + 20rpx);
		border-bottom: 2rpx solid #E5E5E5;
		box-shadow: 0 4rpx 12rpx rgba(0, 0, 0, 0.05);
	}

	.title {
		font-size: 36rpx;
		font-weight: bold;
		color: #333333;
		text-align: center;
	}

	/* 历史记录列表 */
	.history-list {
		padding: 20rpx;
	}

	/* 空状态 */
	.empty-state {
		display: flex;
		flex-direction: column;
		align-items: center;
		justify-content: center;
		padding: 120rpx 40rpx;
		text-align: center;
	}

	.empty-icon {
		font-size: 120rpx;
		margin-bottom: 40rpx;
		opacity: 0.6;
	}

	.empty-text {
		font-size: 32rpx;
		color: #666666;
		margin-bottom: 16rpx;
	}

	.empty-desc {
		font-size: 28rpx;
		color: #999999;
		line-height: 1.5;
	}

	/* 历史记录项 */
	.history-item {
		background: #FFFFFF;
		border-radius: 16rpx;
		padding: 24rpx;
		margin-bottom: 20rpx;
		display: flex;
		box-shadow: 0 4rpx 12rpx rgba(0, 0, 0, 0.08);
		transition: all 0.3s ease;
	}

	.history-item:active {
		transform: scale(0.98);
		box-shadow: 0 2rpx 8rpx rgba(0, 0, 0, 0.12);
	}

	.item-left {
		margin-right: 24rpx;
	}

	.thumbnail {
		width: 120rpx;
		height: 120rpx;
		border-radius: 12rpx;
		background: #f0f0f0;
	}

	.item-right {
		flex: 1;
		display: flex;
		flex-direction: column;
		justify-content: space-between;
	}

	.item-info {
		flex: 1;
	}

	.item-title {
		font-size: 32rpx;
		font-weight: 500;
		color: #333333;
		margin-bottom: 12rpx;
		display: block;
	}

	.item-time {
		font-size: 26rpx;
		color: #999999;
		margin-bottom: 12rpx;
		display: block;
	}

	.item-status {
		font-size: 24rpx;
		padding: 6rpx 12rpx;
		border-radius: 12rpx;
		display: inline-block;
	}

	.status-completed {
		background: #E8F5E8;
		color: #52C41A;
	}

	.status-processing {
		background: #FFF7E6;
		color: #FAAD14;
	}

	.status-failed {
		background: #FFF2F0;
		color: #FF4D4F;
	}

	.item-actions {
		display: flex;
		gap: 16rpx;
		margin-top: 16rpx;
	}

	.action-btn {
		padding: 12rpx 24rpx;
		border-radius: 20rpx;
		background: #F0F0F0;
		transition: all 0.3s ease;
	}

	.action-btn:active {
		transform: scale(0.95);
	}

	.action-btn.danger {
		background: #FFE7E7;
	}

	.action-text {
		font-size: 26rpx;
		color: #666666;
	}

	.action-btn.danger .action-text {
		color: #FF4D4F;
	}
</style>
