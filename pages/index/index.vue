<template>
	<view class="container">
		<!-- 顶部标题栏 -->
		<view class="header">
			<view class="title-container">
				<view class="app-icon">📦</view>
				<text class="app-title">一键祛魅</text>
			</view>
			<view class="action-buttons">
				<text class="action-btn">反馈</text>
				<text class="action-btn">⋯</text>
				<text class="close-btn">✕</text>
			</view>
		</view>

		<!-- 主要内容区域 -->
		<view class="main-content">
			<!-- 图片轮播区域 -->
			<view class="swiper-container">
				<swiper class="swiper" :indicator-dots="true" :autoplay="true" :interval="3000" :duration="500" 
						indicator-color="rgba(255,255,255,0.5)" indicator-active-color="#ffffff">
					<swiper-item v-for="(item, index) in swiperImages" :key="index">
						<view class="swiper-item">
							<image :src="item.url" mode="aspectFill" class="swiper-image" @error="onImageError"></image>
						</view>
					</swiper-item>
				</swiper>
			</view>
			
			<!-- 上传按钮 -->
			<view class="upload-section">
				<button class="upload-btn" @tap="uploadImage">
					<view class="upload-icon">📷</view>
					<text class="upload-text">上传图片</text>
				</button>
			</view>
		</view>
	</view>
</template>

<script>
	export default {
		data() {
			return {
				swiperImages: [
					{
						url: 'https://dyqap.xjxwh.top/qumei/1.gif',
						id: 1
					},
					{
						url: 'https://dyqap.xjxwh.top/qumei/2.gif', 
						id: 2
					},
					{
						url: 'https://dyqap.xjxwh.top/qumei/3.gif',
						id: 3
					},
					{
						url: 'https://dyqap.xjxwh.top/qumei/4.gif',
						id: 4
					}
				]
			}
		},
		onLoad() {
			console.log('主页加载完成');
		},
		methods: {
			// 上传图片方法（placeholder）
			uploadImage() {
				console.log('点击上传图片');
				uni.showToast({
					title: '上传功能待实现',
					icon: 'none'
				});
				// TODO: 实现图片选择和上传逻辑
			},
			
			// 图片加载错误处理
			onImageError(e) {
				console.log('图片加载失败:', e);
			}
		}
	}
</script>

<style scoped>
	.container {
		height: 100vh;
		background: linear-gradient(180deg, #667EEA 0%, #764BA2 100%);
		display: flex;
		flex-direction: column;
	}

	/* 顶部标题栏 */
	.header {
		display: flex;
		justify-content: space-between;
		align-items: center;
		padding: 20rpx 40rpx;
		padding-top: calc(var(--status-bar-height) + 20rpx);
		background: rgba(255, 255, 255, 0.1);
		backdrop-filter: blur(10rpx);
	}

	.title-container {
		display: flex;
		align-items: center;
	}

	.app-icon {
		font-size: 48rpx;
		margin-right: 20rpx;
	}

	.app-title {
		font-size: 36rpx;
		font-weight: bold;
		color: #FFFFFF;
	}

	.action-buttons {
		display: flex;
		align-items: center;
		gap: 30rpx;
	}

	.action-btn, .close-btn {
		color: #FFFFFF;
		font-size: 32rpx;
		padding: 10rpx;
	}

	/* 主要内容区域 */
	.main-content {
		flex: 1;
		display: flex;
		flex-direction: column;
		justify-content: center;
		align-items: center;
		padding: 40rpx;
	}

	/* 轮播图区域 */
	.swiper-container {
		width: 100%;
		height: 800rpx;
		border-radius: 24rpx;
		overflow: hidden;
		box-shadow: 0 16rpx 48rpx rgba(0, 0, 0, 0.3);
		margin-bottom: 80rpx;
	}

	.swiper {
		width: 100%;
		height: 100%;
	}

	.swiper-item {
		width: 100%;
		height: 100%;
		display: flex;
		justify-content: center;
		align-items: center;
		background: #f0f0f0;
	}

	.swiper-image {
		width: 100%;
		height: 100%;
		border-radius: 24rpx;
	}

	/* 上传按钮区域 */
	.upload-section {
		width: 100%;
		display: flex;
		justify-content: center;
	}

	.upload-btn {
		background: linear-gradient(135deg, #667EEA 0%, #764BA2 100%);
		border: none;
		border-radius: 50rpx;
		padding: 24rpx 80rpx;
		display: flex;
		align-items: center;
		justify-content: center;
		box-shadow: 0 8rpx 24rpx rgba(102, 126, 234, 0.4);
		transition: all 0.3s ease;
	}

	.upload-btn:active {
		transform: scale(0.95);
		box-shadow: 0 4rpx 12rpx rgba(102, 126, 234, 0.6);
	}

	.upload-icon {
		font-size: 40rpx;
		margin-right: 16rpx;
	}

	.upload-text {
		color: #FFFFFF;
		font-size: 32rpx;
		font-weight: 500;
	}
</style>
