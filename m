Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728098;
	b=P4xpvf8Xf44t9QdEBh3i5DH8mo49/2d9iWmDq68U8b/5zWkLVSu/okcBv+yoZ9wERn75
	 BbHpgpjcRO9I/hy6sH7eBeSCh6XeU34NUgj7afCH+zsqxujMm7W2fn7CXwbPo/SR6MMM2
	 Ck0AwUfMpYlHKqdIWNw4zl9Us2DAKWn6dlFCz3zqPrDXU6224jrfBDVb/+P8206fBa1yv
	 pZQxMhd8PGarCLsgEVt7ReVe5NFRhaPRZMiFc+2XIk0SxqPlM6MrMCtAQu3rqLAL8OQw8
	 Cww6LKhYZ42Mln4uWf4fiI0nokXnnpDpGswqjAzQuW9bLsd9Vb/1epZjxFzKwYqDCeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728098;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=BmZEs5vHkBKjgVpQCJBlrtMs6P5yXJc7KIzLnwoWUxw=;
	b=GE4a1OvvbJJyIsTAOY+yQOmRJLBnathSOxKco11Y0EW3PthrDch9+4b93H0OzV64cPl9
	 mAAiA0pX7TICd2owEpsiVhcUuKrh2xBTrEeDjjEVW1h48/pgGrK3Zn4N3UsHvPb/BD9if
	 wUbm7QY9cgWEOSHm1fB246MJ13NDsfJ9mxxwxGuAmmPdNwJCYXvsVi3Y2vBDXmZY8RyUh
	 njEtla/oqlrSUSQjtbF3oFVtPJzAjhMWh18K/F675o6KKPN7HQQyrkJ8IunBw3WEs/Owa
	 4wyARDzvWa2S8dpgnR5Tvv97Ip+dMXVLhUof+xFLrrcinxcGlv/Hb+b8Rot+bjXHoSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZK3VaPKJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E79606A332;
	Sun, 20 Dec 2026 00:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZK3VaPKJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2613A1F000DD;
	Sun, 20 Dec 2026 00:54:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728098;
	bh=BmZEs5vHkBKjgVpQCJBlrtMs6P5yXJc7KIzLnwoWUxw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZK3VaPKJCczW2VNakouq5uhN/j1EB2UAr+R9c5cSClozxX6qBUTasJJJs4ZzpTEFt
	 vDdH/e0Ig6sxILW1uGg0SgaqyTl8fdhoZSZvmcLNn8nKrwfDM4pweLKmR+Dw69IK5g
	 1BDslZjnDuolS+t1WjNgJKhvCPOi8pEFgQRCKTB0oemD+uEjAKmhkR7Xren/PR54EV
	 TKJ6+BI/t2ABmakEbIU40qT3f9YpEnj/6l+66bdREsfz6XLr9LcBaa++e4Aot6wnMu
	 TOHna2HAD7d8Nn+Z690/tgMRZPrR+6YAasyuCOdjFzIfu9nmRsoQuiarOVC+D/RkiP
	 UD4CYwkuclofQ==
Subject: Re: [PATCH net-next 2/2] selftests: xsk: drop the zero-copy tailroom
From: netdev-bot+sashiko@kernel.org
To: bjorn@kernel.org
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 andrew+netdev@lunn.ch, shuah@kernel.org, dtatulea@nvidia.com,
 netdev@vger.kernel.org, bpf@vger.kernel.org, horms@kernel.org,
 sdf@fomichev.me, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, linux-kselftest@vger.kernel.org
Date: Sun, 20 Dec 2026 00:54:56 +0000
Message-ID: <179772809670.3147.8052663381794902010@kernel.org>
In-Reply-To: <20261218081905.831289-3-bjorn@kernel.org>
References: <20261218081905.831289-3-bjorn@kernel.org>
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

- [Medium] This patch makes STAT_RX_DROPPED fail on every kernel that
  lacks the previous patch in this series, commit "xsk: Give zero-copy…

--

selftests: xsk: drop the zero-copy tailroom

This patch removes the skb_shared_info tailroom from the RX_DROPPED and
XDP_ADJUST_TAIL_GROW_MULTI_BUFF xsk selftest cases. It follows the previous
patch, which gives zero-copy buffers the whole chunk. It also removes the
TAILROOM_CASES expected-failure handling for veth in xsk.py and the
umem_tailroom capability.

> diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.c b/tools/testing/selftests/net/lib/xsk/test_xsk.c
> index 2aadb95c61faf..e46a9c50bc515 100644
> --- a/tools/testing/selftests/net/lib/xsk/test_xsk.c
> +++ b/tools/testing/selftests/net/lib/xsk/test_xsk.c
> @@ -2212,17 +2212,16 @@ int testapp_headroom(struct test_spec *test)
>  int testapp_stats_rx_dropped(struct test_spec *test)
>  {
>  	struct xsk_umem_info *umem = test->ifobj_rx->xsk->umem;
> -	u32 umem_tr = xsk_get_cap(test, umem_tailroom);
>  
>  	if (test->mode == TEST_MODE_ZC) {
>  		ksft_print_msg("Can not run RX_DROPPED test for ZC mode\n");
>  		return TEST_SKIP;
>  	}
>  
> -	if (pkt_stream_replace_half(test, (MIN_PKT_SIZE * 3) + umem_tr, 0))
> +	if (pkt_stream_replace_half(test, MIN_PKT_SIZE * 3, 0))
>  		return TEST_FAILURE;
>  	umem->frame_headroom = umem->frame_size -
> -		XDP_PACKET_HEADROOM - (MIN_PKT_SIZE * 2) - umem_tr;
> +		XDP_PACKET_HEADROOM - (MIN_PKT_SIZE * 2);

[Severity: Medium]
Will this make STAT_RX_DROPPED fail on every kernel without the previous
patch in this series ("xsk: Give zero-copy multi-buffer pools the whole
chunk")? That would include current stable kernels.

With a 4096 byte frame and IPv4 (MIN_PKT_SIZE == 64), the headroom here is
now 4096 - 256 - 128 = 3712. That is exactly the new limit in
xdp_umem_reg():

net/xdp/xdp_umem.c:xdp_umem_reg() {
    ...
	if (headroom > chunk_size - XDP_PACKET_HEADROOM - 128)
		return -EINVAL;
    ...
}

Before the previous patch, the check also subtracted
SKB_DATA_ALIGN(sizeof(struct skb_shared_info)). On x86_64 with 17 frags,
that puts the limit at 4096 - 256 - 320 - 128 = 3392.

On those kernels UMEM registration returns -EINVAL through
xsk_configure_umem(), and the case fails outright.

The old values (headroom 3392 and a 512 byte packet) fit within both the
old and the new limit, and they still produced drops on both kernels.

This patch also removes the TAILROOM_CASES expected-failure branch from
_setup_veth() in tools/testing/selftests/drivers/net/xsk.py. Nothing else
probes the limit, falls back to the old headroom on -EINVAL, or skips.

The commit message notes "RX_DROPPED now fails on kernels without the
previous patch". However, Documentation/dev-tools/kselftest.rst says that
mainline kselftests are run on older stable kernels and that "it is
important to keep code that can still test an older kernel".

Could this case fall back or skip when the larger headroom is rejected?
Otherwise stable test rings would see a new failure in
skb_/drv_STAT_RX_DROPPED.

>  	if (pkt_stream_receive_half(test))
>  		return TEST_FAILURE;
>  	test->ifobj_rx->validation_func = validate_rx_dropped;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218081905.831289-1-bjorn%40kernel.org
