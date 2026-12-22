Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930554;
	b=kSPuV4GO12xGaNxX2zQQQOCGW+4SmlBH9ARJhayzVxeN7m5XUrqXU7xk5DFlkajGwuku
	 UeU0L2/FW3vSBB79r5n3FDqg+/CqoGnBpRV8DNTtHO28EGjKX+Lp9mIto7AdW+1qyf1m9
	 VHofCQJE3Uf5VCCnJ5bfzRGPl4TeK8l9pv6c445sVB0LEnTs6BjVKpGDrb8MfRw7YI9jT
	 FeP2ZQflY2AyWIrl9f9HPDoEhKQrk2TnBYm3zhDy1cnEajha94kV013CvqnzgGkb7iL9f
	 7nNEWLwFY5XdloAmiqn6GLjp3yT+p2OB7P/0heTPtpbhOwybhxKCqfsVCOIq3HWgXJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930554;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=2JGz2uQcHYdVKi3FfS9WR6NQ05FERfZJK0mDO2Ovms0=;
	b=qccJe7DTRsZ6xZA2++SESywYecvoYQ0sLnNq89P4S33VFFntByesPc3GyLM7iDJh+HHd
	 76948VAYEI6/p7FfBh0Il8gO/3q0Jg85GeKgHXd+/gj6tMe1SpcttRD6d3Mm9TjL5+3FR
	 Pz9ebeiI4cIYFT1Rk75oCZiko2RLTDE6ocAb9AD59M5skwrGLUXobGQaCGayTYRIJ15Tu
	 Q5i4zKGxBIgsewMDv2QoQ4aAYRkP02WgKpD4OgXhUU+59tu5+qWDwkUczurXwegGfO5ff
	 y+KMC/zU8a2tYlHvuXoZVixasWzse3zPm7BiuojUA05rHYjvkVxJ3VS5nc9rvy6c31Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lZ2BFILf;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A4B606A31A;
	Tue, 22 Dec 2026 09:09:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75A4B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lZ2BFILf
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 7C1DFC0728F;
	Tue, 22 Dec 2026 09:09:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0B7D4602E5;
	Tue, 22 Dec 2026 09:09:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5CEF1103C1A6A;
	Tue, 22 Dec 2026 10:08:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797930548; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=2JGz2uQcHYdVKi3FfS9WR6NQ05FERfZJK0mDO2Ovms0=;
	b=lZ2BFILf+o9OpTdySifk/HNd2CkV3C224TUI4Sg5YxZrJ3vqikNzuGHbIpPR0V1ibeV3iI
	LvOATUp1n82jIgmnowSRaPZt7MYGxDyrTUuRgeEKeshlzoQboDBOH8vmN1cfcLwgT8FG3F
	ALhD1GaqEycvSKl9I0zPG3s5p7fFjkgGEOKpAJ9yahvnYsiKH/1o+2+TmXLkY4GvnUbjUj
	0EMa3scfWXrccv3a2hyi/GZavkSD498VRzdjXQ0dU/IOBxsHgKT9vfbPlXO9FPhMQRx+n3
	Hc9we+Wy89sn5rbk0gGrFoIF2lb5KgZvb0lM7ISVb+r+cvPSV9Tg5MBkc9snFw==
Message-ID: <00d516dc-9f8b-4ca5-8c6a-37df7ed47f03@bootlin.com>
Date: Tue, 22 Dec 2026 10:08:53 +0100
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v8 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
To: Hongmei Xu <hongmei.xu@oss.qualcomm.com>,
 Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
 Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Bartosz Golaszewski <brgl@kernel.org>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>,
 Russell King <linux@armlinux.org.uk>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Serge Semin <fancer.lancer@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, netdev@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
 bpf@vger.kernel.org
References: <20261222-stmmac-safety-fixes-v8-0-b9c81659dd5d@oss.qualcomm.com>
 <20261222-stmmac-safety-fixes-v8-2-b9c81659dd5d@oss.qualcomm.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261222-stmmac-safety-fixes-v8-2-b9c81659dd5d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/22/26 05:27, Hongmei Xu wrote:
> MAC fault HW interrupt is enabled by default at power-on. Stale status
> accumulated during boot asserts the HW interrupt line before the handler
> is registered. When the safety IRQ is registered in stmmac_open() on
> ifconfig up, the IRQ fires immediately. On a PREEMPT_RT system, ifconfig
> is preempted continuously, leading to RCU stalls and a watchdog crash.
> 
> Rework dwxgmac3_safety_feat_config() and dwmac5_safety_feat_config() to
> mask all FuSa interrupt enables and drain stale status registers when
> called with any non-NULL safety_cfg. dwxgmac3_safety_feat_config() also
> introduces per-field gating based on safety_cfg flags. Add such a call
> in stmmac_hw_setup() before request_irq(). When called with NULL, skip
> disable/drain and re-enable all features directly (the platform provides
> no per-feature config).
> 
> Rework stmmac_safety_feat_configuration() to accept a boolean enable
> parameter. Call it with false in stmmac_hw_setup() to drain and suppress
> safety interrupts before the safety IRQ handler is registered, and with
> true in stmmac_mac_link_up() to re-enable safety features after link is
> established. Also call it with false in stmmac_mac_link_down() to
> suppress safety interrupts during link-down/up cycles.

It doesn't seem to apply, it depends on commits that are in net-next

> Additional changes:
> - dwxgmac3_handle_mac_err() checks XGMAC_RCWE in XGMAC_MAC_CSR_SW_CTRL
>   before writing back XGMAC_MAC_DPP_FSM_INT_STATUS
> - struct stmmac_safety_feature_cfg gains mrxfee and hdmaee fields;
>   dwxgmac2.h adds XGMAC_MTL_ECC_CONTROL bits and XGMAC_RXFCEIE;

>   dwxgmac3_mtl_errors[] exposes new ethtool -S counters: RXFCES, SCES,
>   SAMS, SUES, RXFAMS, RXFUES

This should definitely go to net-next after it re-opens.

> - stmmac_safety_feat_configuration() downgrades netdev_info() logs to
>   netdev_dbg() to avoid log spam on every link down/up cycle
> - reorder phylink_start() and stmmac_vlan_restore() after
>   stmmac_request_irq() in __stmmac_open(); remove phylink_stop() from
>   irq_error: label as a consequence of the reorder
> - early return in stmmac_safety_feat_interrupt() when !dma_cap.asp

Can you split this up a bit ? Focus on the error you need fixing, the rest
can wait for net-next :)

Maxime

> Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety IRQ")
> Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> ---
>  drivers/net/ethernet/stmicro/stmmac/dwmac5.c       |  39 +++++-
>  drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  10 ++
>  .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 135 +++++++++++++++++----
>  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  53 +++++---
>  include/linux/stmmac.h                             |  20 +--
>  5 files changed, 206 insertions(+), 51 deletions(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> index f1bb981cab7c..36e1de772a1a 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> @@ -202,8 +202,45 @@ int dwmac5_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
>  	if (!asp)
>  		return -EINVAL;
>  
> -	if (!safety_feat_cfg)
> +	if (safety_feat_cfg) {
> +		/* 1. Disable and drain ECC interrupt sources */
> +		writel(0x0, ioaddr + MTL_ECC_INT_ENABLE);
> +		writel(0x0, ioaddr + DMA_ECC_INT_ENABLE);
> +
> +		value = readl(ioaddr + MTL_ECC_CONTROL);
> +		value &= ~(TSOEE | MRXPEE | MESTEE | MRXEE | MTXEE);
> +		writel(value, ioaddr + MTL_ECC_CONTROL);
> +
> +		value = readl(ioaddr + MTL_ECC_INT_STATUS);
> +		writel(value, ioaddr + MTL_ECC_INT_STATUS);
> +
> +		value = readl(ioaddr + DMA_ECC_INT_STATUS);
> +		writel(value, ioaddr + DMA_ECC_INT_STATUS);
> +
> +		/* 2. Disable FSM parity/timeout and DPP */
> +		if (asp > 0x1) {
> +			value = readl(ioaddr + MAC_FSM_CONTROL);
> +			value &= ~(PRTYEN | TMOUTEN);
> +			writel(value, ioaddr + MAC_FSM_CONTROL);
> +
> +			value = readl(ioaddr + MTL_DPP_CONTROL);
> +			value &= ~(EPSI | EDPP);
> +			writel(value, ioaddr + MTL_DPP_CONTROL);
> +
> +			value = readl(ioaddr + MAC_DPP_FSM_INT_STATUS);
> +			writel(value, ioaddr + MAC_DPP_FSM_INT_STATUS);
> +		}
> +
> +		/* All-zero cfg: disable-only path, return without re-enabling */
> +		if (!safety_feat_cfg->tsoee && !safety_feat_cfg->mestee &&
> +		    !safety_feat_cfg->mrxee && !safety_feat_cfg->mtxee &&
> +		    !safety_feat_cfg->mrxpee && !safety_feat_cfg->prtyen &&
> +		    !safety_feat_cfg->tmouten && !safety_feat_cfg->edpp &&
> +		    !safety_feat_cfg->epsi)
> +			return 0;
> +	} else {
>  		safety_feat_cfg = &all_safety_feats;
> +	}
>  
>  	/* 1. Enable Safety Features */
>  	value = readl(ioaddr + MTL_ECC_CONTROL);
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> index f8ab347f7b5b..c7bb4d3d215c 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> @@ -274,10 +274,20 @@
>  #define XGMAC_ADDR			GENMASK(9, 0)
>  #define XGMAC_MTL_RXP_IACC_DATA		0x000010b4
>  #define XGMAC_MTL_ECC_CONTROL		0x000010c0
> +#define XGMAC_MTL_ECC_CONTROL_MTXED	BIT(0)   /* MTL Tx FIFO ECC Checker Disable */
> +#define XGMAC_MTL_ECC_CONTROL_MRXED	BIT(1)   /* MTL Rx FIFO ECC Checker Disable */
> +#define XGMAC_MTL_ECC_CONTROL_MGCLED	BIT(2)   /* MTL GCL ECC Checker Disable */
> +#define XGMAC_MTL_ECC_CONTROL_MRXPED	BIT(3)   /* MTL Rx Parser ECC Checker Disable */
> +#define XGMAC_MTL_ECC_CONTROL_TSOED	BIT(4)   /* TSO Memory ECC Checker Disable */
> +#define XGMAC_MTL_ECC_CONTROL_HDMAED	BIT(6)   /* HDMA ECC Checker Disable */
> +#define XGMAC_MTL_ECC_CONTROL_RXFED	BIT(16)  /* MAC RXF Memory ECC Checker Disable */
> +#define XGMAC_MAC_CSR_SW_CTRL		0x00000290
> +#define XGMAC_RCWE			BIT(0)
>  #define XGMAC_MTL_SAFETY_INT_STATUS	0x000010c4
>  #define XGMAC_MEUIS			BIT(1)
>  #define XGMAC_MECIS			BIT(0)
>  #define XGMAC_MTL_ECC_INT_ENABLE	0x000010c8
> +#define XGMAC_RXFCEIE			BIT(16)
>  #define XGMAC_RPCEIE			BIT(12)
>  #define XGMAC_ECEIE			BIT(8)
>  #define XGMAC_RXCEIE			BIT(4)
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index c43e8c597a09..cd19210258fb 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> @@ -684,10 +684,12 @@ static void dwxgmac3_handle_mac_err(struct net_device *ndev,
>  				    void __iomem *ioaddr, bool correctable,
>  				    struct stmmac_safety_stats *stats)
>  {
> +	bool w1c = !!(readl(ioaddr + XGMAC_MAC_CSR_SW_CTRL) & XGMAC_RCWE);
>  	u32 value;
>  
>  	value = readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
> -	writel(value, ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
> +	if (w1c)
> +		writel(value, ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
>  
>  	dwxgmac3_log_error(ndev, value, correctable, "MAC",
>  			   dwxgmac3_mac_errors, STAT_OFF(mac_errors), stats);
> @@ -710,13 +712,13 @@ static const struct dwxgmac3_error_desc dwxgmac3_mtl_errors[32]= {
>  	{ true, "RPAMS", "MTL RX Parser Memory Address Mismatch Error" },
>  	{ true, "RPUES", "MTL RX Parser Memory Error" },
>  	{ false, "UNKNOWN", "Unknown Error" }, /* 15 */
> -	{ false, "UNKNOWN", "Unknown Error" }, /* 16 */
> -	{ false, "UNKNOWN", "Unknown Error" }, /* 17 */
> -	{ false, "UNKNOWN", "Unknown Error" }, /* 18 */
> +	{ true, "SCES", "MTL SGF GCL Memory Correctable Error" }, /* 16 */
> +	{ true, "SAMS", "MTL SGF GCL Memory Address Mismatch Error" }, /* 17 */
> +	{ true, "SUES", "MTL SGF GCL Memory Uncorrectable Error" }, /* 18 */
>  	{ false, "UNKNOWN", "Unknown Error" }, /* 19 */
> -	{ false, "UNKNOWN", "Unknown Error" }, /* 20 */
> -	{ false, "UNKNOWN", "Unknown Error" }, /* 21 */
> -	{ false, "UNKNOWN", "Unknown Error" }, /* 22 */
> +	{ true, "RXFCES", "MAC RXF Memory Correctable Error" }, /* 20 */
> +	{ true, "RXFAMS", "MAC RXF Memory Address Mismatch Error" }, /* 21 */
> +	{ true, "RXFUES", "MAC RXF Memory Uncorrectable Error" }, /* 22 */
>  	{ false, "UNKNOWN", "Unknown Error" }, /* 23 */
>  	{ false, "UNKNOWN", "Unknown Error" }, /* 24 */
>  	{ false, "UNKNOWN", "Unknown Error" }, /* 25 */
> @@ -837,26 +839,113 @@ static int
>  dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
>  			    struct stmmac_safety_feature_cfg *safety_cfg)
>  {
> +	/* all_safety_feats is used when safety_cfg is NULL (enable everything) */
> +	struct stmmac_safety_feature_cfg all_safety_feats = {
> +		.mrxfee = 1,
> +		.hdmaee = 1,
> +		.tsoee = 1,
> +		.mrxpee = 1,
> +		.mestee = 1,
> +		.mrxee = 1,
> +		.mtxee = 1,
> +		.edpp = 1,
> +		.prtyen = 1,
> +		.tmouten = 1,
> +	};
>  	u32 value;
>  
>  	if (!asp)
>  		return -EINVAL;
>  
> -	/* 1. Enable Safety Features */
> -	writel(0x0, ioaddr + XGMAC_MTL_ECC_CONTROL);
> +	if (safety_cfg) {
> +		/* 1. Disable and drain ECC interrupt sources */
> +		writel(0x0, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> +		writel(0x0, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> +		value = readl(ioaddr + XGMAC_MTL_ECC_CONTROL);
> +		value |= XGMAC_MTL_ECC_CONTROL_MTXED | XGMAC_MTL_ECC_CONTROL_MRXED |
> +			 XGMAC_MTL_ECC_CONTROL_MGCLED | XGMAC_MTL_ECC_CONTROL_MRXPED |
> +			 XGMAC_MTL_ECC_CONTROL_TSOED | XGMAC_MTL_ECC_CONTROL_HDMAED |
> +			 XGMAC_MTL_ECC_CONTROL_RXFED;
> +		writel(value, ioaddr + XGMAC_MTL_ECC_CONTROL);
> +
> +		value = readl(ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> +		writel(value, ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> +
> +		value = readl(ioaddr + XGMAC_DMA_ECC_INT_STATUS);
> +		writel(value, ioaddr + XGMAC_DMA_ECC_INT_STATUS);
> +
> +		/* 2. Disable and drain FSM/DPP interrupt sources */
> +		if (asp != 0x4) {
> +			bool w1c = !!(readl(ioaddr + XGMAC_MAC_CSR_SW_CTRL) & XGMAC_RCWE);
> +
> +			value = readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
> +			value &= ~(XGMAC_PRTYEN | XGMAC_TMOUTEN);
> +			writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
> +
> +			value = readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
> +			value |= XGMAC_DPP_DISABLE;
> +			writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
> +
> +			value = readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
> +			if (w1c)
> +				writel(value, ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
> +
> +			value = readl(ioaddr + XGMAC_DMA_DPP_INT_STATUS);
> +			writel(value, ioaddr + XGMAC_DMA_DPP_INT_STATUS);
> +		}
> +
> +		/* All-zero cfg: disable-only path, return without re-enabling */
> +		if (!safety_cfg->mrxfee && !safety_cfg->hdmaee &&
> +		    !safety_cfg->tsoee && !safety_cfg->mrxpee &&
> +		    !safety_cfg->mestee && !safety_cfg->mrxee &&
> +		    !safety_cfg->mtxee && !safety_cfg->prtyen &&
> +		    !safety_cfg->tmouten && !safety_cfg->edpp)
> +			return 0;
> +	} else {
> +		safety_cfg = &all_safety_feats;
> +	}
>  
> -	/* 2. Enable MTL Safety Interrupts */
> +	/* 3. Enable ECC control based on safety_cfg */
> +	value = readl(ioaddr + XGMAC_MTL_ECC_CONTROL);
> +	value |= XGMAC_MTL_ECC_CONTROL_MTXED | XGMAC_MTL_ECC_CONTROL_MRXED |
> +		 XGMAC_MTL_ECC_CONTROL_MGCLED | XGMAC_MTL_ECC_CONTROL_MRXPED |
> +		 XGMAC_MTL_ECC_CONTROL_TSOED | XGMAC_MTL_ECC_CONTROL_HDMAED |
> +		 XGMAC_MTL_ECC_CONTROL_RXFED;
> +	if (safety_cfg->mtxee)
> +		value &= ~XGMAC_MTL_ECC_CONTROL_MTXED;
> +	if (safety_cfg->mrxee)
> +		value &= ~XGMAC_MTL_ECC_CONTROL_MRXED;
> +	if (safety_cfg->mestee)
> +		value &= ~XGMAC_MTL_ECC_CONTROL_MGCLED;
> +	if (safety_cfg->mrxpee)
> +		value &= ~XGMAC_MTL_ECC_CONTROL_MRXPED;
> +	if (safety_cfg->tsoee)
> +		value &= ~XGMAC_MTL_ECC_CONTROL_TSOED;
> +	if (safety_cfg->hdmaee)
> +		value &= ~XGMAC_MTL_ECC_CONTROL_HDMAED;
> +	if (safety_cfg->mrxfee)
> +		value &= ~XGMAC_MTL_ECC_CONTROL_RXFED;
> +	writel(value, ioaddr + XGMAC_MTL_ECC_CONTROL);
> +
> +	/* 4. Enable MTL Safety Interrupts */
>  	value = readl(ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> -	value |= XGMAC_RPCEIE; /* RX Parser Memory Correctable Error */
> -	value |= XGMAC_ECEIE; /* EST Memory Correctable Error */
> -	value |= XGMAC_RXCEIE; /* RX Memory Correctable Error */
> -	value |= XGMAC_TXCEIE; /* TX Memory Correctable Error */
> +	if (safety_cfg->mrxfee)
> +		value |= XGMAC_RXFCEIE; /* RXF Memory Correctable Error */
> +	if (safety_cfg->mrxpee)
> +		value |= XGMAC_RPCEIE; /* RX Parser Memory Correctable Error */
> +	if (safety_cfg->mestee)
> +		value |= XGMAC_ECEIE;  /* EST Memory Correctable Error */
> +	if (safety_cfg->mrxee)
> +		value |= XGMAC_RXCEIE; /* RX Memory Correctable Error */
> +	if (safety_cfg->mtxee)
> +		value |= XGMAC_TXCEIE; /* TX Memory Correctable Error */
>  	writel(value, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
>  
> -	/* 3. Enable DMA Safety Interrupts */
> +	/* 5. Enable DMA Safety Interrupts */
>  	value = readl(ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
>  	value |= XGMAC_DCEIE; /* Descriptor Cache Memory Correctable Error */
> -	value |= XGMAC_TCEIE; /* TSO Memory Correctable Error */
> +	if (safety_cfg->tsoee)
> +		value |= XGMAC_TCEIE; /* TSO Memory Correctable Error */
>  	writel(value, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
>  
>  	/* 0x4: Only ECC Protection for External Memory feature is
> @@ -865,16 +954,18 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
>  	if (asp == 0x4)
>  		return 0;
>  
> -	/* 4. Enable Parity and Timeout for FSM */
> +	/* 6. Enable Parity and Timeout for FSM */
>  	value = readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
> -	value |= XGMAC_PRTYEN; /* FSM Parity Feature */
> -	value |= XGMAC_TMOUTEN; /* FSM Timeout Feature */
> +	if (safety_cfg->prtyen)
> +		value |= XGMAC_PRTYEN; /* FSM Parity Feature */
> +	if (safety_cfg->tmouten)
> +		value |= XGMAC_TMOUTEN; /* FSM Timeout Feature */
>  	writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
>  
> -	/* 5. Enable Data Path Parity Protection */
> +	/* 7. Enable Data Path Parity Protection */
>  	value = readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
> -	/* already enabled by default, explicit enable it again */
> -	value &= ~XGMAC_DPP_DISABLE;
> +	if (safety_cfg->edpp)
> +		value &= ~XGMAC_DPP_DISABLE;
>  	writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
>  
>  	return 0;
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index 39a65e9753ab..74f8eafc035b 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -1085,11 +1085,32 @@ static int stmmac_mac_finish(struct phylink_config *config, unsigned int mode,
>  	return 0;
>  }
>  
> +static void stmmac_safety_feat_configuration(struct stmmac_priv *priv, bool en)
> +{
> +	if (priv->dma_cap.asp) {
> +		if (en) {
> +			netdev_dbg(priv->dev, "Enabling Safety Features\n");
> +			stmmac_safety_feat_config(priv, priv->ioaddr, priv->dma_cap.asp,
> +						  priv->plat->safety_feat_cfg);
> +		} else {
> +			struct stmmac_safety_feature_cfg disable_cfg = {};
> +
> +			netdev_dbg(priv->dev, "Disabling Safety Features\n");
> +			stmmac_safety_feat_config(priv, priv->ioaddr,
> +						  priv->dma_cap.asp, &disable_cfg);
> +		}
> +	} else {
> +		netdev_dbg(priv->dev, "No Safety Features support found\n");
> +	}
> +}
> +
>  static void stmmac_mac_link_down(struct phylink_config *config,
>  				 unsigned int mode, phy_interface_t interface)
>  {
>  	struct stmmac_priv *priv = netdev_priv(to_net_dev(config->dev));
>  
> +	stmmac_safety_feat_configuration(priv, false);
> +
>  	stmmac_mac_set(priv, priv->ioaddr, false);
>  	if (priv->dma_cap.eee)
>  		stmmac_set_eee_pls(priv, priv->hw, false);
> @@ -1199,6 +1220,8 @@ static void stmmac_mac_link_up(struct phylink_config *config,
>  
>  	if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
>  		stmmac_hwtstamp_correct_latency(priv, priv);
> +
> +	stmmac_safety_feat_configuration(priv, true);
>  }
>  
>  static void stmmac_mac_disable_tx_lpi(struct phylink_config *config)
> @@ -3099,6 +3122,9 @@ static bool stmmac_safety_feat_interrupt(struct stmmac_priv *priv)
>  {
>  	int ret;
>  
> +	if (!priv->dma_cap.asp)
> +		return false;
> +
>  	ret = stmmac_safety_feat_irq_status(priv, priv->dev,
>  			priv->ioaddr, priv->dma_cap.asp, &priv->sstats);
>  	if (ret && (ret != -EINVAL)) {
> @@ -3652,17 +3678,6 @@ static void stmmac_mtl_configuration(struct stmmac_priv *priv)
>  		stmmac_mac_config_rss(priv);
>  }
>  
> -static void stmmac_safety_feat_configuration(struct stmmac_priv *priv)
> -{
> -	if (priv->dma_cap.asp) {
> -		netdev_info(priv->dev, "Enabling Safety Features\n");
> -		stmmac_safety_feat_config(priv, priv->ioaddr, priv->dma_cap.asp,
> -					  priv->plat->safety_feat_cfg);
> -	} else {
> -		netdev_info(priv->dev, "No Safety Features support found\n");
> -	}
> -}
> -
>  /* STM32MP25xx (dwmac v5.3) states "Do not enable time-based scheduling for
>   * channels on which the TSO feature is enabled." If we have a skb for a
>   * channel which has TBS enabled, fall back to software GSO.
> @@ -3734,8 +3749,10 @@ static int stmmac_hw_setup(struct net_device *dev)
>  			return ret;
>  	}
>  
> -	/* Initialize Safety Features */
> -	stmmac_safety_feat_configuration(priv);
> +	/* Disable and drain FuSa HW before IRQ registration to prevent
> +	 * a default-enabled safety IRQ storm during request_irq().
> +	 */
> +	stmmac_safety_feat_configuration(priv, false);
>  
>  	ret = stmmac_rx_ipc(priv, priv->hw);
>  	if (!ret) {
> @@ -4226,14 +4243,14 @@ static int __stmmac_open(struct net_device *dev,
>  
>  	stmmac_init_coalesce(priv);
>  
> -	phylink_start(priv->phylink);
> -
> -	stmmac_vlan_restore(priv);
> -
>  	ret = stmmac_request_irq(dev);
>  	if (ret)
>  		goto irq_error;
>  
> +	phylink_start(priv->phylink);
> +
> +	stmmac_vlan_restore(priv);
> +
>  	stmmac_enable_all_queues(priv);
>  	netif_tx_start_all_queues(priv->dev);
>  	stmmac_enable_all_dma_irq(priv);
> @@ -4241,8 +4258,6 @@ static int __stmmac_open(struct net_device *dev,
>  	return 0;
>  
>  irq_error:
> -	phylink_stop(priv->phylink);
> -
>  	stmmac_stop_all_dma(priv);
>  
>  	for (chan = 0; chan < priv->plat->tx_queues_to_use; chan++)
> diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
> index 528da651ed7f..dda37b711eb2 100644
> --- a/include/linux/stmmac.h
> +++ b/include/linux/stmmac.h
> @@ -159,15 +159,17 @@ struct stmmac_txq_cfg {
>  };
>  
>  struct stmmac_safety_feature_cfg {
> -	u32 tsoee;
> -	u32 mrxpee;
> -	u32 mestee;
> -	u32 mrxee;
> -	u32 mtxee;
> -	u32 epsi;
> -	u32 edpp;
> -	u32 prtyen;
> -	u32 tmouten;
> +	u32 mrxfee;   /* XGMAC3: enable MAC RXF memory ECC */
> +	u32 hdmaee;   /* XGMAC3: enable HDMA memory ECC */
> +	u32 tsoee;    /* enable TSO memory ECC */
> +	u32 mrxpee;   /* enable MTL RX parser memory ECC */
> +	u32 mestee;   /* enable MTL EST (GCL) memory ECC */
> +	u32 mrxee;    /* enable MTL RX FIFO memory ECC */
> +	u32 mtxee;    /* enable MTL TX FIFO memory ECC */
> +	u32 epsi;     /* GMAC4: enable parity port for external interface */
> +	u32 edpp;     /* enable data path parity protection */
> +	u32 prtyen;   /* enable FSM parity checking */
> +	u32 tmouten;  /* enable FSM timeout feature */
>  };
>  
>  /* Addresses that may be customized by a platform */
> 

