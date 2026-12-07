Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623752;
	b=fNC/YpYhp6urEq5oWimAEf+KXBjM3tsUWMg3OdVv7IfZTl5Kn2Zgu7vmzDEy1b8bTz4s
	 X/ePpb//C0Nm3eKktjQAchajClZexYVBuBpz1E3T6ZU86bguFtO+mYw2oTGt+uiW9ThAA
	 NNBaA7rcYpE+pM0LN11jUpI/C9G0PiDx2E2oPxuNDtcV2rEXOceMNCCM3V6A62Eu9fd6M
	 vEMPJob91buVXQfCiFA4C30UtW21VZ8FSsJvu79habn5QUoKCLVBtv4hBysqa25nNM9IX
	 z5N/VgkF1iwYhQ4/VXYEIdI8Lv55RdX7BVreK4zj9AOZB+E8jDSckYM35OShOKXHIBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=GGDiX5WoYn24/ufd6otIV4VySQcOa7TH1WQM/miHVkA=;
	b=DiXN5prJ5nVJd2F9ZuptVeLD8+yw/kZbb3VCCn6qaSBvM17Ir4eais8qs/k4QzKf5qeG
	 8KyPKYhwEqNl/UBbRMHMEYYKWnL2RaFSV9+SXuiID8E20AIg+kipEfce1DjDBu9djlcTH
	 644fQuRWcxqBBzR+28RkSYuGya8fOrTFOZmLbTvyyQ8JgkvuxLxAwKiQP6vS7ulhXrDet
	 OTXshxs8tfisc8usj/vIAZHYEhMgKt0YVi/IsfoCjj72XuB9RrMGJoyq/E1J/gkp16dJZ
	 w2iXQR9SvJWEuUJXK4jM+4NZncFD3dzzHV/Ah28FCZn6AXfJpDSL7IcIxIJ4LqFCx5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwgtFvKz;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2590606A321
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 06:09:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2590606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwgtFvKz
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so647755b3a.1
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 22:09:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796623750; x=1797228550; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GGDiX5WoYn24/ufd6otIV4VySQcOa7TH1WQM/miHVkA=;
        b=BwgtFvKzAV8FisosN+kuIVvEBuDmuV7KBqvOBTtPpyprXmXPaElr/2jM42W8kPlQBc
         VdPlBg4FbkVAFjAuDutVFFALE3bbnpEkHebzFX8zeXWMHtFfNqf6P6XPjqmdhvbjp7q9
         31+79w+iMwBHf6y3MWEAoFHnMqMEHV+vS5r+1KzX0dIPaxhTidrX+qwlfkQMcr/027iV
         xFjQ31hI52Voc3VZas60rEbEFrdwNsRIaGrxJFrsU8YwHT+sIZs0SoUpIIVlgo+DPSJ/
         eO+eVQyg/QQn5Etq0eLT55ogDmbhYneIj4HtuxocyJcwBsOzOUWHP5QyLx+DUH8EhiWH
         W9UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796623750; x=1797228550;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GGDiX5WoYn24/ufd6otIV4VySQcOa7TH1WQM/miHVkA=;
        b=yln3Y+KPW9aWf8mBcxfjUjFpBWyphRyqlJth2sNIJaalfIqSM9dSVwFD7Dm3I7WSNR
         Nc1na+HBs6nbSWpwDKgR8j0Wwj875Xn0Tb5ZvSaFO3faZXwB3488+8B38/eVhJU2smqh
         bAyOo462gVLwrYnYvU5qDT52gk7FRC8T8WfXeCJw4MKE4OTJxAS4l7wm0tpqHHvXgm4O
         2yND7EhIr0DPPjo9TPyNFMcyLH3qIlc+oGlws00pzPbSnVetX6d9JFuKGI1IBBztqmt4
         f7fG41ICoPDIBjxHA1Mirzd+7TCTiO1GSJnuyt9TShZtC+IBmpMVIDRlg7FK5HHm1Bvm
         jSZg==
X-Forwarded-Encrypted: i=1; AL+hErEXa1CnqnRF0qqBatHNGgVg3nD2TiowVTnbcRyU44GkgQiq1MnR3vnwaD68GKIA1hz73oU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8YfkBONWz0WdUaBHvBsLvWBZHDYwk6EbMdix1fXwDy3lBIr3Oh
	2peNxOqjCmjS4YwqbjdpSyjJQX5Ia+hLaCGTCpBGJyYXQNWdBxtoEksD
X-Gm-Gg: AZFdTZfJjgSBhcbc414AiDiQFXq50XaGRkPELLHrq35mj8zni9HrtHo4wR0wKUmUi8r
	63ChgXHmt22zdTKTXnPdP2KXrLJa/oVOck0lpQEAYX/l4RPQJvSWL4O72VB+Ypntu6lKgKHkZAW
	Hs0hBD1mZ90OQdm8lDHZvF63BpmK+A0dTgRLg0gUbevKElfPb2P+SHvGG/NldlP9UKw4mxMEiw0
	NZ6cg7C3pNvK6iZx4kAkK8G42SXw3XjFwOk9VjeBYm5tjyKOdmJWWeIlqbkkZ7SS4SYxSIzMd3O
	Q8zY9CXYkk+cmqqlF/3af3TzmaGxR0PiY2Mo8DN6Shomoo+GQBqM6aSblN/rx2e/xClCcwhtLWY
	CS0j1pQ2VSbDt+BX7hGC/Kgs4o61TQgoNXCZdrfBB4EtmL1mte0LabyCygGinb/1ACwkH4H81T3
	QRXjHXuXfz4tV8pfRV3R55F2+sPrVFJoQeCbMSovYOXJgiMSSZ/NwajmxiwRJRov16MTNdf742y
	6uR8C/SHBJ47xORDy55sk5QwdwhJmO3kYdfpd48hSztFGJOZF3KP0nnuyVLmTVHuZZmFZDWzlvl
	A2wNL9qpNkam0aQklswsqommU1/u6N1S9N+qybsFg386RpYV692hJq5YVwZDDdT10Ls=
X-Received: by 2002:a05:6a00:1ca9:b0:886:d769:615 with SMTP id d2e1a72fcca58-8de2a79673dmr7736105b3a.1.1796623749612;
        Sun, 06 Dec 2026 22:09:09 -0800 (PST)
Received: from ?IPV6:2620:10d:c085:21e1::1133? ([2620:10d:c090:400::5:2e46])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de138818e7sm5115891b3a.54.2026.12.06.22.09.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 22:09:09 -0800 (PST)
Message-ID: <bbdfa144-8401-47b6-84b3-4b6befa9100d@gmail.com>
Date: Sun, 6 Dec 2026 22:09:07 -0800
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
Subject: Re: [PATCH net-next v5 4/6] e1000e: use libeth for Rx buffer
 management
To: Matteo Croce <technoboy85@gmail.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Nemo D'ACREMONT <nemo.dacremont@dacremont.xyz>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org,
 intel-wired-lan@lists.osuosl.org, linux-kernel@vger.kernel.org
References: <20261204204400.87468-1-technoboy85@gmail.com>
 <20261204204400.87468-5-technoboy85@gmail.com>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <20261204204400.87468-5-technoboy85@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/4/26 12:43 PM, Matteo Croce wrote:
> The driver has two Rx routines, selected at configuration time via
> function pointers: one for the standard MTU, which receives into linear
> skbs and drops frames spanning more than one descriptor, and one for
> jumbo frames, which receives into pages and chains them into skb frags.
> 
> Replace both with a single Rx routine, using the libeth helpers to
> manage the buffers:
> - the Rx buffers are allocated from a page_pool created by libeth when
>    the interface is brought up, and destroyed when it goes down;
> - the received buffers are assembled into an xdp_buff, which can span
>    multiple descriptors and NAPI polls, and then converted into an skb;
> - the hardware is always programmed for 2 KB buffers, as it only
>    supports buffer sizes which are powers of two, and frames which don't
>    fit in a single buffer span multiple descriptors. When long packet
>    reception is disabled, frames are never bigger than a VLAN tagged
>    frame, so the buffers are allocated just big enough to fit them,
>    allowing two buffers per 4 KB page.
> 
> The adapter->clean_rx and adapter->alloc_rx_buf function pointers are
> removed, together with rx_buffer_len, as the buffer size no longer
> depends on the MTU.
> 
> As the buffers are recycled by the page_pool, copying small frames into
> a new skb is no longer useful, so remove the copybreak module parameter.
> 
> Signed-off-by: Matteo Croce <technoboy85@gmail.com>
> ---
>   .../device_drivers/ethernet/intel/e1000e.rst  |  15 -
>   drivers/net/ethernet/intel/Kconfig            |   1 +
>   drivers/net/ethernet/intel/e1000e/e1000.h     |  46 +-
>   drivers/net/ethernet/intel/e1000e/netdev.c    | 789 ++++++------------
>   drivers/net/ethernet/intel/e1000e/param.c     |   6 -
>   5 files changed, 261 insertions(+), 596 deletions(-)
> 
> diff --git a/Documentation/networking/device_drivers/ethernet/intel/e1000e.rst b/Documentation/networking/device_drivers/ethernet/intel/e1000e.rst
> index d8f810afdd49..fab6ebc0cf95 100644
> --- a/Documentation/networking/device_drivers/ethernet/intel/e1000e.rst
> +++ b/Documentation/networking/device_drivers/ethernet/intel/e1000e.rst
> @@ -163,21 +163,6 @@ It ensures that an interrupt is generated after the initial Packet is sent on
>   the wire within the set amount of time. Proper tuning, along with TxIntDelay,
>   may improve traffic throughput in specific network conditions.
>   
> -copybreak
> ----------
> -:Valid Range: 0-xxxxxxx (0=off)
> -:Default Value: 256
> -
> -The driver copies all packets below or equaling this size to a fresh receive
> -buffer before handing it up the stack.
> -This parameter differs from other parameters because it is a single (not 1,1,1
> -etc.) parameter applied to all driver instances and it is also available
> -during runtime at /sys/module/e1000e/parameters/copybreak.
> -
> -To use copybreak, type::
> -
> -    modprobe e1000e.ko copybreak=128
> -
>   SmartPowerDownEnable
>   --------------------
>   :Valid Range: 0,1
> diff --git a/drivers/net/ethernet/intel/Kconfig b/drivers/net/ethernet/intel/Kconfig
> index 780f113986ea..786237a093c7 100644
> --- a/drivers/net/ethernet/intel/Kconfig
> +++ b/drivers/net/ethernet/intel/Kconfig
> @@ -63,6 +63,7 @@ config E1000E
>   	depends on PCI && (!SPARC32 || BROKEN)
>   	depends on PTP_1588_CLOCK_OPTIONAL
>   	select CRC32
> +	select LIBETH_XDP
>   	help
>   	  This driver supports the PCI-Express Intel(R) PRO/1000 gigabit
>   	  ethernet family of adapters. For PCI or PCI-X e1000 adapters,
> diff --git a/drivers/net/ethernet/intel/e1000e/e1000.h b/drivers/net/ethernet/intel/e1000e/e1000.h
> index 533d1981eb5e..41c96edf1a9c 100644
> --- a/drivers/net/ethernet/intel/e1000e/e1000.h
> +++ b/drivers/net/ethernet/intel/e1000e/e1000.h
> @@ -23,6 +23,8 @@
>   #include <linux/mdio.h>
>   #include <linux/mutex.h>
>   #include <linux/pm_qos.h>
> +#include <net/libeth/types.h>
> +#include <net/xdp.h>
>   #include "hw.h"
>   
>   struct e1000_info;
> @@ -61,6 +63,9 @@ struct e1000_info;
>   /* How many Rx Buffers do we bundle into one write to the hardware ? */
>   #define E1000_RX_BUFFER_WRITE		16 /* Must be power of 2 */
>   
> +/* Rx buffer size programmed into the hardware */
> +#define E1000_RX_BUFFER_LEN		2048
> +
>   #define AUTO_ALL_MODES			0
>   #define E1000_EEPROM_APME		0x0400
>   
> @@ -127,19 +132,12 @@ enum e1000_boards {
>   struct e1000_buffer {
>   	dma_addr_t dma;
>   	struct sk_buff *skb;
> -	union {
> -		/* Tx */
> -		struct {
> -			unsigned long time_stamp;
> -			u16 length;
> -			u16 next_to_watch;
> -			unsigned int segs;
> -			unsigned int bytecount;
> -			u16 mapped_as_page;
> -		};
> -		/* Rx */
> -		struct page *page;
> -	};
> +	unsigned long time_stamp;
> +	u16 length;
> +	u16 next_to_watch;
> +	unsigned int segs;
> +	unsigned int bytecount;
> +	u16 mapped_as_page;
>   };
>   
>   struct e1000_ring {
> @@ -155,16 +153,22 @@ struct e1000_ring {
>   	void __iomem *head;
>   	void __iomem *tail;
>   
> -	/* array of buffer information structs */
> +	/* array of buffer information structs, Tx only */
>   	struct e1000_buffer *buffer_info;
>   
> +	/* Rx buffers and the page_pool they are allocated from */
> +	struct libeth_fqe *rx_fqes;
> +	struct page_pool *pp;
> +	u32 truesize;
> +	/* frame spanning multiple NAPI polls */
> +	struct libeth_xdp_buff_stash xdp;
> +	struct xdp_rxq_info xdp_rxq;
> +
>   	char name[IFNAMSIZ + 5];
>   	u32 ims_val;
>   	u32 itr_val;
>   	void __iomem *itr_register;
>   	int set_itr;
> -
> -	struct sk_buff *rx_skb_top;
>   };
>   
>   /* PHY register snapshot values */
> @@ -192,7 +196,6 @@ struct e1000_adapter {
>   
>   	unsigned long active_vlans[BITS_TO_LONGS(VLAN_N_VID)];
>   	u32 bd_number;
> -	u32 rx_buffer_len;
>   	u16 mng_vlan_id;
>   	u16 link_speed;
>   	u16 link_duplex;
> @@ -244,11 +247,7 @@ struct e1000_adapter {
>   	u32 tx_hwtstamp_skipped;
>   
>   	/* Rx */
> -	bool (*clean_rx)(struct e1000_ring *ring, int *work_done,
> -			 int work_to_do) ____cacheline_aligned_in_smp;
> -	void (*alloc_rx_buf)(struct e1000_ring *ring, int cleaned_count,
> -			     gfp_t gfp);
> -	struct e1000_ring *rx_ring;
> +	struct e1000_ring *rx_ring ____cacheline_aligned_in_smp;
>   
>   	u32 rx_int_delay;
>   	u32 rx_abs_int_delay;
> @@ -436,7 +435,6 @@ s32 e1000e_get_base_timinca(struct e1000_adapter *adapter, u32 *timinca);
>   
>   #define FLAG2_CRC_STRIPPING               BIT(0)
>   #define FLAG2_HAS_PHY_WAKEUP              BIT(1)
> -#define FLAG2_IS_DISCARDING               BIT(2)
>   #define FLAG2_DISABLE_ASPM_L1             BIT(3)
>   #define FLAG2_HAS_PHY_STATS               BIT(4)
>   #define FLAG2_HAS_EEE                     BIT(5)
> @@ -496,8 +494,6 @@ void e1000e_get_hw_control(struct e1000_adapter *adapter);
>   void e1000e_release_hw_control(struct e1000_adapter *adapter);
>   void e1000e_write_itr(struct e1000_adapter *adapter, u32 itr);
>   
> -extern unsigned int copybreak;
> -
>   extern const struct e1000_info e1000_82571_info;
>   extern const struct e1000_info e1000_82572_info;
>   extern const struct e1000_info e1000_82573_info;
> diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
> index 391ff8f91ab5..155dc8d32348 100644
> --- a/drivers/net/ethernet/intel/e1000e/netdev.c
> +++ b/drivers/net/ethernet/intel/e1000e/netdev.c
> @@ -26,6 +26,7 @@
>   #include <linux/prefetch.h>
>   #include <linux/suspend.h>
>   #include <linux/dmi.h>
> +#include <net/libeth/xdp.h>
>   
>   #include "e1000.h"
>   #define CREATE_TRACE_POINTS
> @@ -334,7 +335,7 @@ static void e1000e_dump(struct e1000_adapter *adapter)
>   	 * 8 |                      Reserved                       |
>   	 *   +-----------------------------------------------------+
>   	 */
> -	pr_info("R  [desc]      [buf addr 63:0 ] [reserved 63:0 ] [bi->dma       ] [bi->skb] <-- Ext (Read) format\n");
> +	pr_info("R  [desc]      [buf addr 63:0 ] [reserved 63:0 ] [netmem        ] <-- Ext (Read) format\n");
>   	/* Extended Receive Descriptor (Write-Back) Format
>   	 *
>   	 *   63       48 47    32 31    24 23            4 3        0
> @@ -348,12 +349,14 @@ static void e1000e_dump(struct e1000_adapter *adapter)
>   	 *   +------------------------------------------------------+
>   	 *   63       48 47    32 31            20 19               0
>   	 */
> -	pr_info("RWB[desc]      [cs ipid    mrq] [vt   ln xe  xs] [bi->skb] <-- Ext (Write-Back) format\n");
> +	pr_info("RWB[desc]      [cs ipid    mrq] [vt   ln xe  xs] <-- Ext (Write-Back) format\n");
>   
>   	for (i = 0; i < rx_ring->count; i++) {
> +		unsigned long netmem = 0;
>   		const char *next_desc;
>   
> -		buffer_info = &rx_ring->buffer_info[i];
> +		if (rx_ring->rx_fqes)
> +			netmem = (__force unsigned long)rx_ring->rx_fqes[i].netmem;
>   		rx_desc = E1000_RX_DESC_EXT(*rx_ring, i);
>   		u1 = (struct my_u1 *)rx_desc;
>   		staterr = le32_to_cpu(rx_desc->wb.upper.status_error);
> @@ -367,27 +370,17 @@ static void e1000e_dump(struct e1000_adapter *adapter)
>   
>   		if (staterr & E1000_RXD_STAT_DD) {
>   			/* Descriptor Done */
> -			pr_info("%s[0x%03X]     %016llX %016llX ---------------- %p%s\n",
> +			pr_info("%s[0x%03X]     %016llX %016llX%s\n",
>   				"RWB", i,
>   				(unsigned long long)le64_to_cpu(u1->a),
>   				(unsigned long long)le64_to_cpu(u1->b),
> -				buffer_info->skb, next_desc);
> +				next_desc);
>   		} else {
> -			pr_info("%s[0x%03X]     %016llX %016llX %016llX %p%s\n",
> +			pr_info("%s[0x%03X]     %016llX %016llX %016lX%s\n",
>   				"R  ", i,
>   				(unsigned long long)le64_to_cpu(u1->a),
>   				(unsigned long long)le64_to_cpu(u1->b),
> -				(unsigned long long)buffer_info->dma,
> -				buffer_info->skb, next_desc);
> -
> -			if (netif_msg_pktdata(adapter) &&
> -			    buffer_info->skb)
> -				print_hex_dump(KERN_INFO, "",
> -					       DUMP_PREFIX_ADDRESS, 16,
> -					       1,
> -					       buffer_info->skb->data,
> -					       adapter->rx_buffer_len,
> -					       true);
> +				netmem, next_desc);
>   		}
>   	}
>   }
> @@ -468,30 +461,6 @@ static void e1000e_rx_hwtstamp(struct e1000_adapter *adapter, u32 status,
>   	adapter->flags2 &= ~FLAG2_CHECK_RX_HWTSTAMP;
>   }
>   
> -/**
> - * e1000_receive_skb - helper function to handle Rx indications
> - * @adapter: board private structure
> - * @netdev: pointer to netdev struct
> - * @staterr: descriptor extended error and status field as written by hardware
> - * @vlan: descriptor vlan field as written by hardware (no le/be conversion)
> - * @skb: pointer to sk_buff to be indicated to stack
> - **/
> -static void e1000_receive_skb(struct e1000_adapter *adapter,
> -			      struct net_device *netdev, struct sk_buff *skb,
> -			      u32 staterr, __le16 vlan)
> -{
> -	u16 tag = le16_to_cpu(vlan);
> -
> -	e1000e_rx_hwtstamp(adapter, staterr, skb);
> -
> -	skb->protocol = eth_type_trans(skb, netdev);
> -
> -	if (staterr & E1000_RXD_STAT_VP)
> -		__vlan_hwaccel_put_tag(skb, htons(ETH_P_8021Q), tag);
> -
> -	napi_gro_receive(&adapter->napi, skb);
> -}
> -
>   /**
>    * e1000_rx_checksum - Receive Checksum Offload
>    * @adapter: board private structure
> @@ -567,143 +536,45 @@ static void e1000e_update_tdt_wa(struct e1000_ring *tx_ring, unsigned int i)
>   /**
>    * e1000_alloc_rx_buffers - Replace used receive buffers
>    * @rx_ring: Rx descriptor ring
> - * @cleaned_count: number to reallocate
> - * @gfp: flags for allocation
> - **/
> -static void e1000_alloc_rx_buffers(struct e1000_ring *rx_ring,
> -				   int cleaned_count, gfp_t gfp)
> -{
> -	struct e1000_adapter *adapter = rx_ring->adapter;
> -	struct net_device *netdev = adapter->netdev;
> -	struct pci_dev *pdev = adapter->pdev;
> -	union e1000_rx_desc_extended *rx_desc;
> -	struct e1000_buffer *buffer_info;
> -	struct sk_buff *skb;
> -	unsigned int i;
> -	unsigned int bufsz = adapter->rx_buffer_len;
> -
> -	i = rx_ring->next_to_use;
> -	buffer_info = &rx_ring->buffer_info[i];
> -
> -	while (cleaned_count--) {
> -		skb = buffer_info->skb;
> -		if (skb) {
> -			skb_trim(skb, 0);
> -			goto map_skb;
> -		}
> -
> -		skb = __netdev_alloc_skb_ip_align(netdev, bufsz, gfp);
> -		if (!skb) {
> -			/* Better luck next round */
> -			adapter->alloc_rx_buff_failed++;
> -			break;
> -		}
> -
> -		buffer_info->skb = skb;
> -map_skb:
> -		buffer_info->dma = dma_map_single(&pdev->dev, skb->data,
> -						  adapter->rx_buffer_len,
> -						  DMA_FROM_DEVICE);
> -		if (dma_mapping_error(&pdev->dev, buffer_info->dma)) {
> -			dev_err(&pdev->dev, "Rx DMA map failed\n");
> -			adapter->rx_dma_failed++;
> -			break;
> -		}
> -
> -		rx_desc = E1000_RX_DESC_EXT(*rx_ring, i);
> -		rx_desc->read.buffer_addr = cpu_to_le64(buffer_info->dma);
> -
> -		if (unlikely(!(i & (E1000_RX_BUFFER_WRITE - 1)))) {
> -			/* Force memory writes to complete before letting h/w
> -			 * know there are new descriptors to fetch.  (Only
> -			 * applicable for weak-ordered memory model archs,
> -			 * such as IA-64).
> -			 */
> -			wmb();
> -			if (adapter->flags2 & FLAG2_PCIM2PCI_ARBITER_WA)
> -				e1000e_update_rdt_wa(rx_ring, i);
> -			else
> -				writel(i, rx_ring->tail);
> -		}
> -		i++;
> -		if (i == rx_ring->count)
> -			i = 0;
> -		buffer_info = &rx_ring->buffer_info[i];
> -	}
> -
> -	rx_ring->next_to_use = i;
> -}
> -
> -/**
> - * e1000_alloc_jumbo_rx_buffers - Replace used jumbo receive buffers
> - * @rx_ring: Rx descriptor ring
> - * @cleaned_count: number of buffers to allocate this pass
> - * @gfp: flags for allocation
> + * @count: number of buffers to allocate
>    **/
> -
> -static void e1000_alloc_jumbo_rx_buffers(struct e1000_ring *rx_ring,
> -					 int cleaned_count, gfp_t gfp)
> -{
> +static void e1000_alloc_rx_buffers(struct e1000_ring *rx_ring, u32 count)
> +{
> +	const struct libeth_fq_fp fq = {
> +		.pp		= rx_ring->pp,
> +		.fqes		= rx_ring->rx_fqes,
> +		.truesize	= rx_ring->truesize,
> +		.count		= rx_ring->count,
> +	};
>   	struct e1000_adapter *adapter = rx_ring->adapter;
> -	struct net_device *netdev = adapter->netdev;
> -	struct pci_dev *pdev = adapter->pdev;
> -	union e1000_rx_desc_extended *rx_desc;
> -	struct e1000_buffer *buffer_info;
> -	struct sk_buff *skb;
> -	unsigned int i;
> -	unsigned int bufsz = 256 - 16;	/* for skb_reserve */
> +	u32 ntu = rx_ring->next_to_use;
>   
> -	i = rx_ring->next_to_use;
> -	buffer_info = &rx_ring->buffer_info[i];
> +	/* the buffer queue may be missing if the interface failed to go up */
> +	if (unlikely(!count || !fq.fqes))
> +		return;
>   
> -	while (cleaned_count--) {
> -		skb = buffer_info->skb;
> -		if (skb) {
> -			skb_trim(skb, 0);
> -			goto check_page;
> -		}
> +	do {
> +		union e1000_rx_desc_extended *rx_desc;
> +		dma_addr_t addr;
>   
> -		skb = __netdev_alloc_skb_ip_align(netdev, bufsz, gfp);
> -		if (unlikely(!skb)) {
> +		addr = libeth_rx_alloc(&fq, ntu);
> +		if (addr == DMA_MAPPING_ERROR) {
>   			/* Better luck next round */
>   			adapter->alloc_rx_buff_failed++;
>   			break;
>   		}
>   
> -		buffer_info->skb = skb;
> -check_page:
> -		/* allocate a new page if necessary */
> -		if (!buffer_info->page) {
> -			buffer_info->page = alloc_page(gfp);
> -			if (unlikely(!buffer_info->page)) {
> -				adapter->alloc_rx_buff_failed++;
> -				break;
> -			}
> -		}
> -
> -		if (!buffer_info->dma) {
> -			buffer_info->dma = dma_map_page(&pdev->dev,
> -							buffer_info->page, 0,
> -							PAGE_SIZE,
> -							DMA_FROM_DEVICE);
> -			if (dma_mapping_error(&pdev->dev, buffer_info->dma)) {
> -				adapter->alloc_rx_buff_failed++;
> -				break;
> -			}
> -		}
> +		rx_desc = E1000_RX_DESC_EXT(*rx_ring, ntu);
> +		rx_desc->read.buffer_addr = cpu_to_le64(addr);
>   
> -		rx_desc = E1000_RX_DESC_EXT(*rx_ring, i);
> -		rx_desc->read.buffer_addr = cpu_to_le64(buffer_info->dma);
> -
> -		if (unlikely(++i == rx_ring->count))
> -			i = 0;
> -		buffer_info = &rx_ring->buffer_info[i];
> -	}
> +		if (unlikely(++ntu == rx_ring->count))
> +			ntu = 0;
> +	} while (--count);
>   
> -	if (likely(rx_ring->next_to_use != i)) {
> -		rx_ring->next_to_use = i;
> -		if (unlikely(i-- == 0))
> -			i = (rx_ring->count - 1);
> +	if (likely(rx_ring->next_to_use != ntu)) {
> +		rx_ring->next_to_use = ntu;
> +		if (unlikely(ntu-- == 0))
> +			ntu = rx_ring->count - 1;
>   
>   		/* Force memory writes to complete before letting h/w
>   		 * know there are new descriptors to fetch.  (Only
> @@ -712,9 +583,9 @@ static void e1000_alloc_jumbo_rx_buffers(struct e1000_ring *rx_ring,
>   		 */
>   		wmb();
>   		if (adapter->flags2 & FLAG2_PCIM2PCI_ARBITER_WA)
> -			e1000e_update_rdt_wa(rx_ring, i);
> +			e1000e_update_rdt_wa(rx_ring, ntu);
>   		else
> -			writel(i, rx_ring->tail);
> +			writel(ntu, rx_ring->tail);
>   	}
>   }
>   
> @@ -726,160 +597,148 @@ static inline void e1000_rx_hash(struct net_device *netdev, __le32 rss,
>   }
>   
>   /**
> - * e1000_clean_rx_irq - Send received data up the network stack
> - * @rx_ring: Rx descriptor ring
> - * @work_done: output parameter for indicating completed work
> - * @work_to_do: how many packets we can clean
> + * e1000_rx_strip_fcs - remove the Ethernet FCS from a received frame
> + * @xdp: buffer holding the frame received so far
> + * @len: length of the last buffer of the frame, as written by the hardware
>    *
> - * the return value indicates whether actual cleaning was done, there
> - * is no guarantee that everything was cleaned
> + * Used when the hardware is not stripping the FCS. As the frame can span
> + * multiple buffers, the FCS can be split between the last two of them.
> + *
> + * Return: the length of the last buffer without the FCS.
>    **/
> -static bool e1000_clean_rx_irq(struct e1000_ring *rx_ring, int *work_done,
> -			       int work_to_do)
> +static u32 e1000_rx_strip_fcs(struct libeth_xdp_buff *xdp, u32 len)
>   {
> -	struct e1000_adapter *adapter = rx_ring->adapter;
> -	struct net_device *netdev = adapter->netdev;
> -	struct pci_dev *pdev = adapter->pdev;
> -	struct e1000_hw *hw = &adapter->hw;
> -	union e1000_rx_desc_extended *rx_desc, *next_rxd;
> -	struct e1000_buffer *buffer_info, *next_buffer;
> -	u32 length, staterr;
> -	unsigned int i;
> -	int cleaned_count = 0;
> -	bool cleaned = false;
> -	unsigned int total_rx_bytes = 0, total_rx_packets = 0;
> +	struct skb_shared_info *sinfo;
> +	u32 trim;
>   
> -	i = rx_ring->next_to_clean;
> -	rx_desc = E1000_RX_DESC_EXT(*rx_ring, i);
> -	staterr = le32_to_cpu(rx_desc->wb.upper.status_error);
> -	buffer_info = &rx_ring->buffer_info[i];
> +	if (likely(len >= ETH_FCS_LEN))
> +		return len - ETH_FCS_LEN;
>   
> -	while (staterr & E1000_RXD_STAT_DD) {
> -		struct sk_buff *skb;
> +	/* part of the FCS is at the end of the previous buffer */
> +	trim = ETH_FCS_LEN - len;
>   
> -		if (*work_done >= work_to_do)
> -			break;
> -		(*work_done)++;
> -		dma_rmb();	/* read descriptor and rx_buffer_info after status DD */
> +	if (!xdp->data)
> +		return 0;
>   
> -		skb = buffer_info->skb;
> -		buffer_info->skb = NULL;
> +	if (!xdp_buff_has_frags(&xdp->base)) {
> +		xdp->base.data_end -= trim;
> +		return 0;
> +	}
>   
> -		prefetch(skb->data - NET_IP_ALIGN);
> +	sinfo = xdp_get_shared_info_from_buff(&xdp->base);
> +	skb_frag_size_sub(&sinfo->frags[sinfo->nr_frags - 1], trim);
> +	sinfo->xdp_frags_size -= trim;
>   
> -		i++;
> -		if (i == rx_ring->count)
> -			i = 0;
> -		next_rxd = E1000_RX_DESC_EXT(*rx_ring, i);
> -		prefetch(next_rxd);
> +	return 0;
> +}
>   
> -		next_buffer = &rx_ring->buffer_info[i];
> +/**
> + * e1000_rx_populate_skb - fill an skb with the Rx descriptor information
> + * @skb: skb built from the received frame
> + * @xdp: buffer holding the received frame
> + * @rs: Rx NAPI statistics
> + *
> + * Return: always true, the skb is passed up the stack.
> + **/
> +static bool e1000_rx_populate_skb(struct sk_buff *skb,
> +				  const struct libeth_xdp_buff *xdp,
> +				  struct libeth_rq_napi_stats *rs)
> +{
> +	const union e1000_rx_desc_extended *rx_desc = xdp->desc;
> +	const struct e1000_ring *rx_ring;
> +	struct e1000_adapter *adapter;
> +	u32 staterr;
>   
> -		cleaned = true;
> -		cleaned_count++;
> -		dma_unmap_single(&pdev->dev, buffer_info->dma,
> -				 adapter->rx_buffer_len, DMA_FROM_DEVICE);
> -		buffer_info->dma = 0;
> +	rx_ring = libeth_xdp_buff_to_rq(xdp, typeof(*rx_ring), xdp_rxq);
> +	adapter = rx_ring->adapter;
> +	staterr = le32_to_cpu(rx_desc->wb.upper.status_error);
>   
> -		length = le16_to_cpu(rx_desc->wb.upper.length);
> +	e1000_rx_checksum(adapter, staterr, skb);
> +	e1000_rx_hash(adapter->netdev, rx_desc->wb.lower.hi_dword.rss, skb);
> +	e1000e_rx_hwtstamp(adapter, staterr, skb);
>   
> -		/* !EOP means multiple descriptors were used to store a single
> -		 * packet, if that's the case we need to toss it.  In fact, we
> -		 * need to toss every packet with the EOP bit clear and the
> -		 * next frame that _does_ have the EOP bit set, as it is by
> -		 * definition only a frame fragment
> -		 */
> -		if (unlikely(!(staterr & E1000_RXD_STAT_EOP)))
> -			adapter->flags2 |= FLAG2_IS_DISCARDING;
> -
> -		if (adapter->flags2 & FLAG2_IS_DISCARDING) {
> -			/* All receives must fit into a single buffer */
> -			e_dbg("Receive packet consumed multiple buffers\n");
> -			/* recycle */
> -			buffer_info->skb = skb;
> -			if (staterr & E1000_RXD_STAT_EOP)
> -				adapter->flags2 &= ~FLAG2_IS_DISCARDING;
> -			goto next_desc;
> -		}
> +	if (staterr & E1000_RXD_STAT_VP)
> +		__vlan_hwaccel_put_tag(skb, htons(ETH_P_8021Q),
> +				       le16_to_cpu(rx_desc->wb.upper.vlan));
>   
> -		if (unlikely((staterr & E1000_RXDEXT_ERR_FRAME_ERR_MASK) &&
> -			     !(netdev->features & NETIF_F_RXALL))) {
> -			/* recycle */
> -			buffer_info->skb = skb;
> -			goto next_desc;
> -		}
> +	return true;
> +}
>   
> -		/* adjust length to remove Ethernet CRC */
> -		if (!(adapter->flags2 & FLAG2_CRC_STRIPPING)) {
> -			/* If configured to store CRC, don't subtract FCS,
> -			 * but keep the FCS bytes out of the total_rx_bytes
> -			 * counter
> -			 */
> -			if (netdev->features & NETIF_F_RXFCS)
> -				total_rx_bytes -= 4;
> -			else
> -				length -= 4;
> -		}
> +/**
> + * e1000_clean_rx_irq - Send received data up the network stack
> + * @rx_ring: Rx descriptor ring
> + * @budget: maximum number of frames to process
> + *
> + * Return: the number of frames processed.
> + **/
> +static int e1000_clean_rx_irq(struct e1000_ring *rx_ring, int budget)
> +{
> +	LIBETH_XDP_ONSTACK_BUFF(xdp);
> +	struct e1000_adapter *adapter = rx_ring->adapter;
> +	struct net_device *netdev = adapter->netdev;
> +	struct libeth_rq_napi_stats rs = { };
> +	u32 ntc = rx_ring->next_to_clean;
> +	u32 cleaned_count = 0;
> +	bool strip_fcs;
>   
> -		total_rx_bytes += length;
> -		total_rx_packets++;
> +	strip_fcs = !(adapter->flags2 & FLAG2_CRC_STRIPPING) &&
> +		    !(netdev->features & NETIF_F_RXFCS);
>   
> -		/* code added for copybreak, this should improve
> -		 * performance for small packets with large amounts
> -		 * of reassembly being done in the stack
> -		 */
> -		if (length < copybreak) {
> -			struct sk_buff *new_skb =
> -				napi_alloc_skb(&adapter->napi, length);
> -			if (new_skb) {
> -				skb_copy_to_linear_data_offset(new_skb,
> -							       -NET_IP_ALIGN,
> -							       (skb->data -
> -								NET_IP_ALIGN),
> -							       (length +
> -								NET_IP_ALIGN));
> -				/* save the skb in buffer_info as good */
> -				buffer_info->skb = skb;
> -				skb = new_skb;
> -			}
> -			/* else just continue with the old one */
> -		}
> -		/* end copybreak code */
> -		skb_put(skb, length);
> +	libeth_xdp_init_buff(xdp, &rx_ring->xdp, &rx_ring->xdp_rxq);
> +
> +	while (likely(rs.packets < budget)) {
> +		union e1000_rx_desc_extended *rx_desc;
> +		u32 staterr, len;
> +
> +		rx_desc = E1000_RX_DESC_EXT(*rx_ring, ntc);
> +		staterr = le32_to_cpu(rx_desc->wb.upper.status_error);
> +		if (!(staterr & E1000_RXD_STAT_DD))
> +			break;
>   
> -		/* Receive Checksum Offload */
> -		e1000_rx_checksum(adapter, staterr, skb);
> +		/* read descriptor and rx buffer after status DD */
> +		dma_rmb();
>   
> -		e1000_rx_hash(netdev, rx_desc->wb.lower.hi_dword.rss, skb);
> +		len = le16_to_cpu(rx_desc->wb.upper.length);
> +		if (unlikely(strip_fcs) && (staterr & E1000_RXD_STAT_EOP))
> +			len = e1000_rx_strip_fcs(xdp, len);
>   
> -		e1000_receive_skb(adapter, netdev, skb, staterr,
> -				  rx_desc->wb.upper.vlan);
> +		libeth_xdp_process_buff(xdp, &rx_ring->rx_fqes[ntc], len);
> +
> +		if (unlikely(++ntc == rx_ring->count))
> +			ntc = 0;
> +		cleaned_count++;
> +
> +		/* errors are only valid for DD + EOP descriptors */
> +		if ((staterr & E1000_RXD_STAT_EOP) && likely(xdp->data)) {
> +			if (unlikely((staterr & E1000_RXDEXT_ERR_FRAME_ERR_MASK) &&
> +				     !(netdev->features & NETIF_F_RXALL)))
> +				libeth_xdp_return_buff_slow(xdp);
> +			else
> +				libeth_xdp_run_pass(xdp, NULL, &adapter->napi,
> +						    &rs, rx_desc, NULL,
> +						    e1000_rx_populate_skb);
> +		}
>   
> -next_desc:
>   		rx_desc->wb.upper.status_error &= cpu_to_le32(~0xFF);
>   
>   		/* return some buffers to hardware, one at a time is too slow */
>   		if (cleaned_count >= E1000_RX_BUFFER_WRITE) {
> -			adapter->alloc_rx_buf(rx_ring, cleaned_count,
> -					      GFP_ATOMIC);
> +			e1000_alloc_rx_buffers(rx_ring, cleaned_count);
>   			cleaned_count = 0;
>   		}
> -
> -		/* use prefetched values */
> -		rx_desc = next_rxd;
> -		buffer_info = next_buffer;
> -
> -		staterr = le32_to_cpu(rx_desc->wb.upper.status_error);
>   	}
> -	rx_ring->next_to_clean = i;
> +
> +	rx_ring->next_to_clean = ntc;
> +	libeth_xdp_save_buff(&rx_ring->xdp, xdp);
>   
>   	cleaned_count = e1000_desc_unused(rx_ring);
>   	if (cleaned_count)
> -		adapter->alloc_rx_buf(rx_ring, cleaned_count, GFP_ATOMIC);
> +		e1000_alloc_rx_buffers(rx_ring, cleaned_count);
>   
> -	adapter->total_rx_bytes += total_rx_bytes;
> -	adapter->total_rx_packets += total_rx_packets;
> -	return cleaned;
> +	adapter->total_rx_bytes += rs.bytes;
> +	adapter->total_rx_packets += rs.packets;
> +
> +	return rs.packets;
>   }
>   
>   static void e1000_put_txbuf(struct e1000_ring *tx_ring,
> @@ -1121,183 +980,65 @@ static bool e1000_clean_tx_irq(struct e1000_ring *tx_ring)
>   	return count < tx_ring->count;
>   }
>   
> -static void e1000_consume_page(struct e1000_buffer *bi, struct sk_buff *skb,
> -			       u16 length)
> -{
> -	bi->page = NULL;
> -	skb->len += length;
> -	skb->data_len += length;
> -	skb->truesize += PAGE_SIZE;
> -}
> -
>   /**
> - * e1000_clean_jumbo_rx_irq - Send received data up the network stack; legacy
> + * e1000_rx_fq_create - create the Rx buffer queue
>    * @rx_ring: Rx descriptor ring
> - * @work_done: output parameter for indicating completed work
> - * @work_to_do: how many packets we can clean
>    *
> - * the return value indicates whether actual cleaning was done, there
> - * is no guarantee that everything was cleaned
> + * The hardware can only use Rx buffers with a size which is a power of two
> + * (see e1000_setup_rctl()), so use 2 KB buffers and let it chain multiple
> + * descriptors for bigger frames. When long packet reception is disabled,
> + * received frames are never bigger than a VLAN tagged frame, so smaller
> + * buffers are enough even if the hardware is set to 2 KB.
> + *
> + * Return: 0 on success, negative on failure
>    **/
> -static bool e1000_clean_jumbo_rx_irq(struct e1000_ring *rx_ring, int *work_done,
> -				     int work_to_do)
> +static int e1000_rx_fq_create(struct e1000_ring *rx_ring)
>   {
>   	struct e1000_adapter *adapter = rx_ring->adapter;
>   	struct net_device *netdev = adapter->netdev;
> -	struct pci_dev *pdev = adapter->pdev;
> -	union e1000_rx_desc_extended *rx_desc, *next_rxd;
> -	struct e1000_buffer *buffer_info, *next_buffer;
> -	u32 length, staterr;
> -	unsigned int i;
> -	int cleaned_count = 0;
> -	bool cleaned = false;
> -	unsigned int total_rx_bytes = 0, total_rx_packets = 0;
> -	struct skb_shared_info *shinfo;
> -
> -	i = rx_ring->next_to_clean;
> -	rx_desc = E1000_RX_DESC_EXT(*rx_ring, i);
> -	staterr = le32_to_cpu(rx_desc->wb.upper.status_error);
> -	buffer_info = &rx_ring->buffer_info[i];
> -
> -	while (staterr & E1000_RXD_STAT_DD) {
> -		struct sk_buff *skb;
> -
> -		if (*work_done >= work_to_do)
> -			break;
> -		(*work_done)++;
> -		dma_rmb();	/* read descriptor and rx_buffer_info after status DD */
> -
> -		skb = buffer_info->skb;
> -		buffer_info->skb = NULL;
> -
> -		++i;
> -		if (i == rx_ring->count)
> -			i = 0;
> -		next_rxd = E1000_RX_DESC_EXT(*rx_ring, i);
> -		prefetch(next_rxd);
> -
> -		next_buffer = &rx_ring->buffer_info[i];
> -
> -		cleaned = true;
> -		cleaned_count++;
> -		dma_unmap_page(&pdev->dev, buffer_info->dma, PAGE_SIZE,
> -			       DMA_FROM_DEVICE);
> -		buffer_info->dma = 0;
> -
> -		length = le16_to_cpu(rx_desc->wb.upper.length);
> -
> -		/* errors is only valid for DD + EOP descriptors */
> -		if (unlikely((staterr & E1000_RXD_STAT_EOP) &&
> -			     ((staterr & E1000_RXDEXT_ERR_FRAME_ERR_MASK) &&
> -			      !(netdev->features & NETIF_F_RXALL)))) {
> -			/* recycle both page and skb */
> -			buffer_info->skb = skb;
> -			/* an error means any chain goes out the window too */
> -			if (rx_ring->rx_skb_top)
> -				dev_kfree_skb_irq(rx_ring->rx_skb_top);
> -			rx_ring->rx_skb_top = NULL;
> -			goto next_desc;
> -		}
> -#define rxtop (rx_ring->rx_skb_top)
> -		if (!(staterr & E1000_RXD_STAT_EOP)) {
> -			/* this descriptor is only the beginning (or middle) */
> -			if (!rxtop) {
> -				/* this is the beginning of a chain */
> -				rxtop = skb;
> -				skb_fill_page_desc(rxtop, 0, buffer_info->page,
> -						   0, length);
> -			} else {
> -				/* this is the middle of a chain */
> -				shinfo = skb_shinfo(rxtop);
> -				skb_fill_page_desc(rxtop, shinfo->nr_frags,
> -						   buffer_info->page, 0,
> -						   length);
> -				/* re-use the skb, only consumed the page */
> -				buffer_info->skb = skb;
> -			}
> -			e1000_consume_page(buffer_info, rxtop, length);
> -			goto next_desc;
> -		} else {
> -			if (rxtop) {
> -				/* end of the chain */
> -				shinfo = skb_shinfo(rxtop);
> -				skb_fill_page_desc(rxtop, shinfo->nr_frags,
> -						   buffer_info->page, 0,
> -						   length);
> -				/* re-use the current skb, we only consumed the
> -				 * page
> -				 */
> -				buffer_info->skb = skb;
> -				skb = rxtop;
> -				rxtop = NULL;
> -				e1000_consume_page(buffer_info, skb, length);
> -			} else {
> -				/* no chain, got EOP, this buf is the packet
> -				 * copybreak to save the put_page/alloc_page
> -				 */
> -				if (length <= copybreak &&
> -				    skb_tailroom(skb) >= length) {
> -					memcpy(skb_tail_pointer(skb),
> -					       page_address(buffer_info->page),
> -					       length);
> -					/* re-use the page, so don't erase
> -					 * buffer_info->page
> -					 */
> -					skb_put(skb, length);
> -				} else {
> -					skb_fill_page_desc(skb, 0,
> -							   buffer_info->page, 0,
> -							   length);
> -					e1000_consume_page(buffer_info, skb,
> -							   length);
> -				}
> -			}
> -		}
> -
> -		/* Receive Checksum Offload */
> -		e1000_rx_checksum(adapter, staterr, skb);
> +	struct libeth_fq fq = {
> +		.count		= rx_ring->count,
> +		.type		= LIBETH_FQE_SHORT,
> +		.truesize	= PAGE_SIZE,
> +		.nid		= NUMA_NO_NODE,
> +	};
> +	u32 len;
> +	int err;
>   
> -		e1000_rx_hash(netdev, rx_desc->wb.lower.hi_dword.rss, skb);
> +	if (netdev->mtu > ETH_DATA_LEN)
> +		len = E1000_RX_BUFFER_LEN;
> +	else
> +		len = VLAN_ETH_FRAME_LEN + ETH_FCS_LEN;
>   
> -		/* probably a little skewed due to removing CRC */
> -		total_rx_bytes += skb->len;
> -		total_rx_packets++;
> +	/* the smallest buffer able to hold len bytes, up to a page */
> +	fq.buf_len = ALIGN(len, LIBETH_RX_BUF_STRIDE);
>   
> -		/* eth type trans needs skb->data to point to something */
> -		if (!pskb_may_pull(skb, ETH_HLEN)) {
> -			e_err("pskb_may_pull failed.\n");
> -			dev_kfree_skb_irq(skb);
> -			goto next_desc;
> -		}
> +	err = libeth_rx_fq_create(&fq, &adapter->napi);
> +	if (err)
> +		return err;
>   
> -		e1000_receive_skb(adapter, netdev, skb, staterr,
> -				  rx_desc->wb.upper.vlan);
> +	if (WARN_ON_ONCE(fq.buf_len < len)) {
> +		err = -EINVAL;
> +		goto err_destroy;
> +	}
>   
> -next_desc:
> -		rx_desc->wb.upper.status_error &= cpu_to_le32(~0xFF);
> +	err = __xdp_rxq_info_reg(&rx_ring->xdp_rxq, netdev, 0,
> +				 adapter->napi.napi_id, fq.truesize);
> +	if (err)
> +		goto err_destroy;
>   
> -		/* return some buffers to hardware, one at a time is too slow */
> -		if (unlikely(cleaned_count >= E1000_RX_BUFFER_WRITE)) {
> -			adapter->alloc_rx_buf(rx_ring, cleaned_count,
> -					      GFP_ATOMIC);
> -			cleaned_count = 0;
> -		}
> +	xdp_rxq_info_attach_page_pool(&rx_ring->xdp_rxq, fq.pp);
>   
> -		/* use prefetched values */
> -		rx_desc = next_rxd;
> -		buffer_info = next_buffer;
> +	rx_ring->pp = fq.pp;
> +	rx_ring->rx_fqes = fq.fqes;
> +	rx_ring->truesize = fq.truesize;
>   
> -		staterr = le32_to_cpu(rx_desc->wb.upper.status_error);
> -	}
> -	rx_ring->next_to_clean = i;
> +	return 0;
>   
> -	cleaned_count = e1000_desc_unused(rx_ring);
> -	if (cleaned_count)
> -		adapter->alloc_rx_buf(rx_ring, cleaned_count, GFP_ATOMIC);
> +err_destroy:
> +	libeth_rx_fq_destroy(&fq);
>   
> -	adapter->total_rx_bytes += total_rx_bytes;
> -	adapter->total_rx_packets += total_rx_packets;
> -	return cleaned;
> +	return err;
>   }
>   
>   /**
> @@ -1306,40 +1047,30 @@ static bool e1000_clean_jumbo_rx_irq(struct e1000_ring *rx_ring, int *work_done,
>    **/
>   static void e1000_clean_rx_ring(struct e1000_ring *rx_ring)
>   {
> -	struct e1000_adapter *adapter = rx_ring->adapter;
> -	struct e1000_buffer *buffer_info;
> -	struct pci_dev *pdev = adapter->pdev;
> -	unsigned int i;
> +	struct libeth_fq fq = {
> +		.fqes	= rx_ring->rx_fqes,
> +		.pp	= rx_ring->pp,
> +	};
>   
> -	/* Free all the Rx ring sk_buffs */
> -	for (i = 0; i < rx_ring->count; i++) {
> -		buffer_info = &rx_ring->buffer_info[i];
> -		if (buffer_info->dma) {
> -			if (adapter->clean_rx == e1000_clean_rx_irq)
> -				dma_unmap_single(&pdev->dev, buffer_info->dma,
> -						 adapter->rx_buffer_len,
> -						 DMA_FROM_DEVICE);
> -			else if (adapter->clean_rx == e1000_clean_jumbo_rx_irq)
> -				dma_unmap_page(&pdev->dev, buffer_info->dma,
> -					       PAGE_SIZE, DMA_FROM_DEVICE);
> -			buffer_info->dma = 0;
> -		}
> +	if (rx_ring->rx_fqes) {
> +		u32 i = rx_ring->next_to_clean;
>   
> -		if (buffer_info->page) {
> -			put_page(buffer_info->page);
> -			buffer_info->page = NULL;
> -		}
> +		libeth_xdp_return_stash(&rx_ring->xdp);
>   
> -		if (buffer_info->skb) {
> -			dev_kfree_skb(buffer_info->skb);
> -			buffer_info->skb = NULL;
> +		/* Free all the buffers owned by the hardware */
> +		while (i != rx_ring->next_to_use) {
> +			libeth_rx_recycle_slow(rx_ring->rx_fqes[i].netmem);
> +
> +			if (unlikely(++i == rx_ring->count))
> +				i = 0;
>   		}
> -	}
>   
> -	/* there also may be some cached data from a chained receive */
> -	if (rx_ring->rx_skb_top) {
> -		dev_kfree_skb(rx_ring->rx_skb_top);
> -		rx_ring->rx_skb_top = NULL;
> +		xdp_rxq_info_detach_mem_model(&rx_ring->xdp_rxq);
> +		xdp_rxq_info_unreg(&rx_ring->xdp_rxq);
> +
> +		libeth_rx_fq_destroy(&fq);
> +		rx_ring->rx_fqes = NULL;
> +		rx_ring->pp = NULL;
>   	}
>   
>   	/* Zero out the descriptor ring */
> @@ -1347,7 +1078,6 @@ static void e1000_clean_rx_ring(struct e1000_ring *rx_ring)
>   
>   	rx_ring->next_to_clean = 0;
>   	rx_ring->next_to_use = 0;
> -	adapter->flags2 &= ~FLAG2_IS_DISCARDING;
>   }
>   
>   static void e1000e_downshift_workaround(struct work_struct *work)
> @@ -1984,31 +1714,22 @@ int e1000e_setup_tx_resources(struct e1000_ring *tx_ring)
>   int e1000e_setup_rx_resources(struct e1000_ring *rx_ring)
>   {
>   	struct e1000_adapter *adapter = rx_ring->adapter;
> -	int size, err = -ENOMEM;
> -
> -	size = sizeof(struct e1000_buffer) * rx_ring->count;
> -	rx_ring->buffer_info = vzalloc(size);
> -	if (!rx_ring->buffer_info)
> -		goto err;
> +	int err;
>   
>   	/* Round up to nearest 4K */
>   	rx_ring->size = rx_ring->count * sizeof(union e1000_rx_desc_extended);
>   	rx_ring->size = ALIGN(rx_ring->size, 4096);
>   
>   	err = e1000_alloc_ring_dma(adapter, rx_ring);
> -	if (err)
> -		goto err;
> +	if (err) {
> +		e_err("Unable to allocate memory for the receive descriptor ring\n");
> +		return err;
> +	}
>   
>   	rx_ring->next_to_clean = 0;
>   	rx_ring->next_to_use = 0;
> -	rx_ring->rx_skb_top = NULL;
>   
>   	return 0;
> -
> -err:
> -	vfree(rx_ring->buffer_info);
> -	e_err("Unable to allocate memory for the receive descriptor ring\n");
> -	return err;
>   }
>   
>   /**
> @@ -2071,9 +1792,6 @@ void e1000e_free_rx_resources(struct e1000_ring *rx_ring)
>   
>   	e1000_clean_rx_ring(rx_ring);
>   
> -	vfree(rx_ring->buffer_info);
> -	rx_ring->buffer_info = NULL;
> -
>   	dma_free_coherent(&pdev->dev, rx_ring->size, rx_ring->desc,
>   			  rx_ring->dma);
>   	rx_ring->desc = NULL;
> @@ -2264,13 +1982,13 @@ static int e1000e_poll(struct napi_struct *napi, int budget)
>   						     napi);
>   	struct e1000_hw *hw = &adapter->hw;
>   	struct net_device *poll_dev = adapter->netdev;
> -	int tx_cleaned, work_done = 0;
> +	int tx_cleaned, work_done;
>   
>   	adapter = netdev_priv(poll_dev);
>   
>   	tx_cleaned = e1000_clean_tx_irq(adapter->tx_ring);
>   
> -	adapter->clean_rx(adapter->rx_ring, &work_done, budget);
> +	work_done = e1000_clean_rx_irq(adapter->rx_ring, budget);
>   
>   	if (!tx_cleaned || work_done == budget)
>   		return budget;
> @@ -2682,25 +2400,9 @@ static void e1000_setup_rctl(struct e1000_adapter *adapter)
>   		e1e_wphy(hw, 22, phy_data);
>   	}
>   
> -	/* Setup buffer sizes */
> -	rctl &= ~E1000_RCTL_SZ_4096;
> -	rctl |= E1000_RCTL_BSEX;
> -	switch (adapter->rx_buffer_len) {
> -	case 2048:
> -	default:
> -		rctl |= E1000_RCTL_SZ_2048;
> -		rctl &= ~E1000_RCTL_BSEX;
> -		break;
> -	case 4096:
> -		rctl |= E1000_RCTL_SZ_4096;
> -		break;
> -	case 8192:
> -		rctl |= E1000_RCTL_SZ_8192;
> -		break;
> -	case 16384:
> -		rctl |= E1000_RCTL_SZ_16384;
> -		break;
> -	}
> +	/* Setup buffer sizes, bigger frames span multiple descriptors */
> +	rctl &= ~(E1000_RCTL_SZ_4096 | E1000_RCTL_BSEX);
> +	rctl |= E1000_RCTL_SZ_2048;
>   
>   	/* Enable Extended Status in all Receive Descriptors */
>   	rfctl = er32(RFCTL);
> @@ -2745,15 +2447,7 @@ static void e1000_configure_rx(struct e1000_adapter *adapter)
>   	u64 rdba;
>   	u32 rdlen, rctl, rxcsum, ctrl_ext;
>   
> -	if (adapter->netdev->mtu > ETH_FRAME_LEN + ETH_FCS_LEN) {
> -		rdlen = rx_ring->count * sizeof(union e1000_rx_desc_extended);
> -		adapter->clean_rx = e1000_clean_jumbo_rx_irq;
> -		adapter->alloc_rx_buf = e1000_alloc_jumbo_rx_buffers;
> -	} else {
> -		rdlen = rx_ring->count * sizeof(union e1000_rx_desc_extended);
> -		adapter->clean_rx = e1000_clean_rx_irq;
> -		adapter->alloc_rx_buf = e1000_alloc_rx_buffers;
> -	}
> +	rdlen = rx_ring->count * sizeof(union e1000_rx_desc_extended);
>   
>   	/* disable receives while setting up the descriptors */
>   	rctl = er32(RCTL);
> @@ -3305,9 +2999,10 @@ static int e1000e_config_hwtstamp(struct e1000_adapter *adapter,
>    * e1000_configure - configure the hardware for Rx and Tx
>    * @adapter: private board structure
>    **/
> -static void e1000_configure(struct e1000_adapter *adapter)
> +static int e1000_configure(struct e1000_adapter *adapter)
>   {
>   	struct e1000_ring *rx_ring = adapter->rx_ring;
> +	int err;
>   
>   	e1000e_set_rx_mode(adapter->netdev);
>   
> @@ -3320,7 +3015,14 @@ static void e1000_configure(struct e1000_adapter *adapter)
>   		e1000e_setup_rss_hash(adapter);
>   	e1000_setup_rctl(adapter);
>   	e1000_configure_rx(adapter);
> -	adapter->alloc_rx_buf(rx_ring, e1000_desc_unused(rx_ring), GFP_KERNEL);
> +
> +	err = e1000_rx_fq_create(rx_ring);
> +	if (err)
> +		return err;
> +
> +	e1000_alloc_rx_buffers(rx_ring, e1000_desc_unused(rx_ring));
> +
> +	return 0;
>   }
>   
>   /**
> @@ -3783,7 +3485,8 @@ static void e1000e_trigger_lsc(struct e1000_adapter *adapter)
>   void e1000e_up(struct e1000_adapter *adapter)
>   {
>   	/* hardware has been reset, we need to reload some things */
> -	e1000_configure(adapter);
> +	if (e1000_configure(adapter))
> +		e_err("Unable to allocate the Rx buffers\n");
>   

Should we return here?

>   	clear_bit(__E1000_DOWN, &adapter->state);
>   
> @@ -4010,7 +3713,6 @@ static int e1000_sw_init(struct e1000_adapter *adapter)
>   {
>   	struct net_device *netdev = adapter->netdev;
>   
> -	adapter->rx_buffer_len = VLAN_ETH_FRAME_LEN + ETH_FCS_LEN;
>   	adapter->max_frame_size = netdev->mtu + VLAN_ETH_HLEN + ETH_FCS_LEN;
>   	adapter->min_frame_size = ETH_ZLEN + ETH_FCS_LEN;
>   	adapter->tx_ring_count = E1000_DEFAULT_TXD;
> @@ -4223,9 +3925,11 @@ int e1000e_open(struct net_device *netdev)
>   	/* before we allocate an interrupt, we must be ready to handle it.
>   	 * Setting DEBUG_SHIRQ in the kernel makes it fire an interrupt
>   	 * as soon as we call pci_request_irq, so we have to setup our
> -	 * clean_rx handler before we do so.
> +	 * Rx buffers before we do so.
>   	 */
> -	e1000_configure(adapter);
> +	err = e1000_configure(adapter);
> +	if (err)
> +		goto err_req_irq;
>   
>   	err = e1000_request_irq(adapter);
>   	if (err)
> @@ -5627,23 +5331,6 @@ static int e1000_change_mtu(struct net_device *netdev, int new_mtu)
>   	if (netif_running(netdev))
>   		e1000e_down(adapter, true);
>   
> -	/* NOTE: netdev_alloc_skb reserves 16 bytes, and typically NET_IP_ALIGN
> -	 * means we reserve 2 more, this pushes us to allocate from the next
> -	 * larger slab size.
> -	 * i.e. RXBUFFER_2048 --> size-4096 slab
> -	 * However with the new *_jumbo_rx* routines, jumbo receives will use
> -	 * fragmented skbs
> -	 */
> -
> -	if (max_frame <= 2048)
> -		adapter->rx_buffer_len = 2048;
> -	else
> -		adapter->rx_buffer_len = 4096;
> -
> -	/* adjust allocation if LPE protects us, and we aren't using SBP */
> -	if (max_frame <= (VLAN_ETH_FRAME_LEN + ETH_FCS_LEN))
> -		adapter->rx_buffer_len = VLAN_ETH_FRAME_LEN + ETH_FCS_LEN;
> -
>   	if (netif_running(netdev))
>   		e1000e_up(adapter);
>   	else
> @@ -7782,5 +7469,7 @@ module_exit(e1000_exit_module);
>   
>   MODULE_DESCRIPTION("Intel(R) PRO/1000 Network Driver");
>   MODULE_LICENSE("GPL v2");
> +MODULE_IMPORT_NS("LIBETH");
> +MODULE_IMPORT_NS("LIBETH_XDP");
>   
>   /* netdev.c */
> diff --git a/drivers/net/ethernet/intel/e1000e/param.c b/drivers/net/ethernet/intel/e1000e/param.c
> index c6f400e6cdea..548e34b9ecfd 100644
> --- a/drivers/net/ethernet/intel/e1000e/param.c
> +++ b/drivers/net/ethernet/intel/e1000e/param.c
> @@ -17,12 +17,6 @@
>   #define OPTION_DISABLED 0
>   #define OPTION_ENABLED  1
>   
> -#define COPYBREAK_DEFAULT 256
> -unsigned int copybreak = COPYBREAK_DEFAULT;
> -module_param(copybreak, uint, 0644);
> -MODULE_PARM_DESC(copybreak,
> -		 "Maximum size of packet that is copied to a new buffer on receive");
> -
>   /* All parameters are treated the same, as an integer array of values.
>    * This macro just reduces the need to repeat the same declaration code
>    * over and over (plus this helps to avoid typo bugs).

