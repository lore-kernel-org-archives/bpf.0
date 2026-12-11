Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989417;
	b=iojIZLdtXavxANuhssie/wyksgK507sUOv9MF1IV8COmWW5SiFRq0m27p6NqI8oEdNSg
	 LcOOIAqtdAq/u+lqOcXvlmbt8RyFChVGGygS3J8r4YPlJndIxTJMIIS88DpdDSdLNW+LV
	 tKI/yLDu7RQj6WYLgFYmDSLPesGSeKC3dZo4bURSNeR8wksDWRnbS/oXpUmvZ7iA/Ikyq
	 QTEL9LfLWgcIdppkNOdUi0YiUzGDn0pAVCJ3OGcQVgZI3xK1SSs6xRr+okDmD9ZGPpPZo
	 V3GUYpTaSxhpKun/RB6bYjNwMXLBxNMy6zLxDYIp4DxflOpxQsF6NseJ/+IVHht3ngg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989417;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=UDB1k7F80c9/hV+hS4lx9ZyBMYogihViWxtrM8BjWJY=;
	b=UY/d+JCmmPoQVeFJzyR/PVI5vSl/GRouZeVCEIDEo2FmGRR8woQ3RnmciqukpOFApT8/
	 6RevSohBoIBy2anXat7tpatsttgWdNG4nmDuQvoeCXtwGei+dCs/kOq4Wp3K6LXyFQVcT
	 qdM2qdkdqwpZ2Sbi+BUXgMNg/CKWLEdaDN3Fh64ExoROo+ow/7EcsGxGJi9eqqR3CNudc
	 L7lai1q2QkDT+2n2VMldEPhnoHmBTXmxQQDzPeBTSjRNkfDjGnC0+qIu/Js3Y3yRiAWhH
	 oX2Vq3shB+46eXoWv0K7qeAUAx2dlJH6pMrGDIOkg2V4Iih6MBTJcTTTfxjbV9jcPZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJuzlU2A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE25B606A698;
	Fri, 11 Dec 2026 11:43:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJuzlU2A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77BEE1F00A10;
	Fri, 11 Dec 2026 11:43:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989417;
	bh=UDB1k7F80c9/hV+hS4lx9ZyBMYogihViWxtrM8BjWJY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZJuzlU2A1STeeahwCjl/hR32h38TdxnahQbDZoVtjd/eFaTJhA21eUFOBsMDxa9+x
	 U56SmH+h2BF188C5x+OWYV5h3MZdQrnLC5+mfyQPoH1HrZhiuVK7qrIBiq5g8e0l59
	 JZ7qYasK3PAAOma8MqrcWdfdaaq5lEX+mCtapVTPvjMix60Xd0nthjmjf9JtJo0FF6
	 UthWFbbOtPDNVvSRHMSTiA4GhiV7L+g6mfeWxP3/udDkWq8EtEhqFxqyS/B6C4ADPF
	 TGl66pu0RvvVuK2mbnPrPgKCpdS09Gt0hJ7CNLDy6N6oUfSYRUVCXHloRfnhW9A6Ge
	 hw3bEWR781vHw==
Subject:
 Re: [PATCH net-next 4/4] eth: mpnic: support configuring the RSS hash fields
From: netdev-bot+sashiko@kernel.org
To: daniel.zahka@gmail.com
Cc: alexanderduyck@fb.com, kuba@kernel.org, kernel-team@meta.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, pabeni@redhat.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, dimitri.daskalakis1@gmail.com, mohsin.bashr@gmail.com,
 edumazet@kernel.org, linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 bpf@vger.kernel.org, daskald@meta.com
Date: Fri, 11 Dec 2026 11:43:36 +0000
Message-ID: <179698941606.3148.4300978971225346464@kernel.org>
In-Reply-To: <20261209-mpnic-rss-v1-4-76f5baa71327@gmail.com>
References: <20261209-mpnic-rss-v1-4-76f5baa71327@gmail.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] mpnic: exact flow_hash check in mpnic_rss_write() drops L4
  hash type

--

> diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
> --- a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
> +++ b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
> @@ -172,6 +172,8 @@ static u64 mpnic_flow_hash_to_rss_en(u32 flow_hash)
>  		en |= MPNIC_RSS_ENA_L4_SRC;
>  	if (flow_hash & RXH_L4_B_2_3)
>  		en |= MPNIC_RSS_ENA_L4_DST;
> +	if (flow_hash & RXH_IP6_FL)
> +		en |= MPNIC_RSS_ENA_IV6_FL_LBL | MPNIC_RSS_ENA_OV6_FL_LBL;
>  
>  	return en;
>  }
>

[Severity: Medium]
With this patch the user can configure supersets of the 4-tuple, for
example rx-flow-hash tcp6 sdfnl (l4_fields | RXH_IP6_FL), or the
4-tuple plus RXH_L2DA. mpnic_rss_write() was not updated for that.
It still uses an exact comparison, flow_hash == l4_fields, to decide
whether to set the packet type bits in mpn->rss_l4_hash_mask. As soon
as the flow label or L2DA is added on top of the 4-tuple, the TCP/UDP
bits are dropped from the mask.

mpnic_rx_hash() then reports the hash as PKT_HASH_TYPE_NONE, so
skb->l4_hash stays 0. Every skb_get_hash() user (RPS/RFS, fq,
fq_codel, tunnels, etc.) then throws away the hardware hash and
re-dissects and re-hashes each packet in software. There is no
correctness problem, but it is a silent performance regression. The
flow label case is the standard PLB setup that rss_flow_label.py
exercises, so it is not an exotic configuration.

The software path already treats a flow label as enough for l4_hash
(see flow_keys_have_l4()), and other RXH_IP6_FL drivers keep
reporting L4 hashes in this case.

Would checking (flow_hash & l4_fields) == l4_fields in
mpnic_rss_write() be correct here? Or is there a hardware reason the
hash should not be reported as L4 when extra fields are mixed in?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-mpnic-rss-v1-0-76f5baa71327%40gmail.com
