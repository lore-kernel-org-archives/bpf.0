Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915160;
	b=XXYPS88OXvLNVJuPKIwYSL6I6gkQqYIJYvgw722pEBO1ZI4/yOE17yXjAaNomWTPzl01
	 pxM1Suf17WkTUL+Kjru0xZEmlhkAdMwOjLFDMHwz/Kr482SecMy29WxG01i50OH7XMsU+
	 0p8gyNXy8kqRoG6B88uN99j1h0TDuG1mZ00Mr9Ve4h6zkJAF6I55jtNjmHDLj23xUeyBM
	 KC7QsF+K7eFC1rbkLmC10IlTVBmVsvfvsikd+vIMjc+kI8VDK3lKrKcrLaECNTf56pwuT
	 eA2sFT4Q+YvWSBP1bxstggHTBSLm6YepaORSWgoES81kleCt8R40gno6/t5yAWAXz6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915160;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=j1l4CPK2eIjYELpgbn4OuStntOTiiCsh1fp2EdT67zg=;
	b=XsshtcxksanQyzYlyE8xhI6y/4kIk86to622H5MHCdVRd/ohNmG7j7slnCcdMlTTW6MQ
	 JJlXwzNAszrl6WmFhk+t9ioFRQdFNOMzcuTKipbrgKlhM0j6hRsEllw31wlC0P4Sk7xJy
	 DTtz9GP+zGlR2eSVZgJxo1vmJGphT5og/6PxYgpgqrTdTv+mMHrzfMQUaRyOc91HQdHvh
	 uYxiS0Yyi3cwe2AaOouVTpQ2Ved7z14NdLI22JcvpR9JaIgvcx9lgdalDNmHPoQHLiPl9
	 qSMUQBGWOE2D16IL1KN32J0P46iT1NwhieBs/fUzhy3NbkAGHEY8IQCYSYmw9N4RN9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fo9btL/l";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C85A4606A31A;
	Thu, 10 Dec 2026 15:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fo9btL/l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 858A61F00936;
	Thu, 10 Dec 2026 15:05:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796915160;
	bh=j1l4CPK2eIjYELpgbn4OuStntOTiiCsh1fp2EdT67zg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fo9btL/lbYruCrpgKk8ek3Oxv3PulOGSYx1/4OAQSILGrCZ8j8fYXaD42Vle5n52P
	 2fEa4HSL8bdahdXN/zb264c7qSj+cyFABF/9kNnyFXoIuMTSX5T63RC+Yuenlzabx6
	 CHa8RSBu/rbxzpCxDHrumgFu4oLxBRQPR1vKWfyVptv0MdLFG675Mi1Q9TbiorvVbu
	 g5ZmjfOAA9sGKf0S5N6M6f6RX5FCV8/+sU9EX0U9D5qxjZsGkCojx6MB1VLLX/pnDu
	 v9nFd+VcJBSQPhw+e5+gTBUZKYdkhRRqkBanJ+r00ZkqgNHqEQKi5S7k73gdFCGSgT
	 +CsyqsOkJ/ezw==
Subject:
 Re: [PATCH net] net: stmmac: reject XDP TX frames exceeding descriptor limits
From: netdev-bot+sashiko@kernel.org
To: lorenzo.bianconi@oss.qualcomm.com
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, boon.leong.ong@intel.com, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org
Date: Thu, 10 Dec 2026 15:05:59 +0000
Message-ID: <179691515908.3148.17619541300451427670@kernel.org>
In-Reply-To: <20261207-stmmac_xdp_tx_unmap_fix-v1-1-061724dd4624@oss.qualcomm.com>
References: <20261207-stmmac_xdp_tx_unmap_fix-v1-1-061724dd4624@oss.qualcomm.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch fixes descriptor-length overflow in only one of
  stmmac's two XDP transmit paths.
- [Low] The new GMAC4/XGMAC check in stmmac_xdp_xmit_xdpf(),
  xdp_get_frame_len(xdpf) > STMMAC_TX_MAX_FRAME_LEN (32767), can never…

--

net: stmmac: reject XDP TX frames exceeding descriptor limits

This patch adds stmmac_xdp_max_buf_len(), which returns the largest buffer
length the current descriptor type and DMA mode allow. stmmac_xdp_xmit_xdpf()
now drops any frame whose head or fragment exceeds that length, and rolls
back the descriptors it has already programmed. On GMAC4/XGMAC it also
rejects frames whose total length does not fit in the 15-bit TDES3
packet-size field.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index 39a65e9753ab9..7b30914702b68 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -5294,19 +5294,31 @@ static unsigned int stmmac_rx_buf2_len(struct stmmac_priv *priv,
>  	return plen > len ? plen - len : 0;
>  }
>  
> +static int stmmac_xdp_max_buf_len(struct stmmac_priv *priv)
> +{
> +	if (dwmac_is_xmac(priv->plat->core_type))
> +		return BUF_SIZE_16KiB;
> +
> +	if (!priv->plat->enh_desc)
> +		return BUF_SIZE_2KiB - 1;
> +
> +	return priv->descriptor_mode == STMMAC_RING_MODE ? BUF_SIZE_4KiB
> +							 : BUF_SIZE_8KiB;
> +}

[Severity: High]
Should this limit also apply to the AF_XDP zero-copy TX path?

stmmac_xdp_xmit_zc() takes the length from the userspace descriptor. It
passes that length straight through as both the buffer1 length and the
total frame length:

stmmac_xdp_xmit_zc() {
    ...
		if (!xsk_tx_peek_desc(pool, &xdp_desc))
			break;
    ...
		stmmac_prepare_tx_desc(priv, tx_desc, 1, xdp_desc.len,
				       false, priv->descriptor_mode, true, true,
				       xdp_desc.len);
    ...
}

Before that, the only length checks are the EST max_sdu check and the XSK
core's chunk_size validation. xdp_umem_reg() allows a chunk_size up to
PAGE_SIZE. stmmac_xdp_enable_pool() only enforces a minimum frame size.

On normal descriptors in ring mode, a process with CAP_NET_RAW can bind a
zero-copy socket and post a TX descriptor with len between 2048 and 4096.
That length goes through:

stmmac_xdp_xmit_zc()
  stmmac_prepare_tx_desc()
    ndesc_prepare_tx_desc()
      norm_set_tx_desc_len_on_ring()

norm_set_tx_desc_len_on_ring() moves the excess into the buffer2 size.
However, this path never programs des3. ndesc_set_addr() only writes des2,
and ndesc_release_tx_desc() and enh_desc_release_tx_desc() only clear
des0/des1.

Wouldn't the MAC then fetch buffer2 from address 0 or a stale address?
That is the same ring-mode problem the commit message describes for
redirected frames.

In chain mode the length is masked instead. On normal descriptors, a
2048-byte frame would become a zero-length buffer.

Enhanced descriptors in ring mode and GMAC4/XGMAC also look affected when
PAGE_SIZE is larger than 4096 or 16368, for example on 64K-page kernels.

The subject is "reject XDP TX frames exceeding descriptor limits". Is it
intended that the two XDP TX paths apply different limits to the same
descriptor fields?

[ ... ]

> @@ -5321,6 +5333,16 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
>  		return STMMAC_XDP_CONSUMED;
>  	}
>  
> +	/* On GMAC4/XGMAC the total frame length is stored in the 15-bit
> +	 * TDES3 packet-size field (TDES3_PACKET_SIZE_MASK/XGMAC_TDES3_FL).
> +	 * Checking each buffer individually is not enough because their sum
> +	 * can still overflow this field, for example for a multi-buffer frame
> +	 * received via XDP redirect.
> +	 */
> +	if (dwmac_is_xmac(priv->plat->core_type) &&
> +	    xdp_get_frame_len(xdpf) > STMMAC_TX_MAX_FRAME_LEN)
> +		return STMMAC_XDP_CONSUMED;

[Severity: Low]
Can this check ever be the one that rejects a frame?

The comment cites "a multi-buffer frame received via XDP redirect". For
redirected frames, __xdp_enqueue() in kernel/bpf/devmap.c already does:

	err = xdp_ok_fwd_dev(dev, xdp_get_frame_len(xdpf));

That limits the total length to the stmmac MTU plus 18 bytes. While XDP is
attached, the MTU is capped at ETH_DATA_LEN.

A devmap egress program that runs later from bq_xmit_all() cannot grow the
frags either. bpf_xdp_frags_increase_tail() returns -EOPNOTSUPP because the
devmap rxq has frag_size == 0.

XDP_TX frames are always linear, because stmmac_rx() drops rx_not_ls frames
in XDP mode. The new len > max_buf_len check already limits the head to
BUF_SIZE_16KiB.

Together these keep the total well below 32767. If the check is only
defensive, could the comment and the commit message say so? Both currently
describe it as closing an overflow that can happen today:

  On GMAC4/XGMAC the total frame length is additionally encoded in the
  15-bit TDES3 packet-size field, which the per-buffer checks cannot bound.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-stmmac_xdp_tx_unmap_fix-v1-1-061724dd4624%40oss.qualcomm.com
