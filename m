Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524027;
	b=A1gz4QxXLJcBVS166L4IqXBuSmrGjEFodNSM/BLYuCpGZLbex3uPJxwxuQZq/wU7RVpD
	 4Q0XzyFX6DiD50UBkUnSpc3imBlLHA+JNDjDmUIwfhHIZa4XyRbgRzBS0PdOFH1vjX60K
	 WkejOsimmZbxwy4peDjgtRa3try4gbm3/cubUIW7X4E4FuUtar0Sp99LMhlD2mRVf3ycb
	 Q/ndL/TLg2RiLDyYCRUvrv0zMRwMhNPhCjQ4huDsfbwwwj1iOyJBL4UiCsVamDA0ZC9UU
	 6vmrNkeKitz6ukiO3AvUwK4uZtMSilkmopVCKJ3r0M+g3tqIr39FFoGuK7lsseavU0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524027;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=T8/UgYhq8mo7Jmv4+n+o+83iJYk93wgKoKOlvlDl+J0=;
	b=ofiGXiuYtQE4l2G/xETK6TvKBgw/TZpqlP62VZTxRud223P/0tpKYbvJpVYW432U79oc
	 jzNwre0cHn0NLR4XaYPUBvyYqAXTdRAA4OJeT+IV/BV0Y/cI64nOhjuiKl+1lVhJ7cW7l
	 Y+fdwBYaACgNHUTnG8QSUBfS/R5c4jLD/WxrDfnzTVObe/PLoF+AMX5V7nkMYPnw5phTB
	 a198F9EsNPqxgaswhBXQsUW+Yyt+F5qGi2fD565E17ifet54EZWqRCiquQz81UNAbO76F
	 en7CMWvbi7hhlaxDUAFKiaDIl7ZepUkriq7bOnT4oDtPhODJVqzXeZ0CJ2F9LvQannw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OHq6ncCX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 258A6606A6B3;
	Thu, 17 Dec 2026 16:13:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OHq6ncCX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD24A1F008B3;
	Thu, 17 Dec 2026 16:13:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524026;
	bh=T8/UgYhq8mo7Jmv4+n+o+83iJYk93wgKoKOlvlDl+J0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OHq6ncCX5GiDyoxa5HK893QgEWlqXt1HTOTvQiK6EHfWpJODh2+1UL8dONea4hunG
	 KoguqRxsc5eSwHryaRtlTtUxyRuSJKu8uy1WF+hvCFuD1PojMuXsbaJ4OBZ3UB8HGJ
	 X1bdT8qBFbn1pHBEfPsfpSgD/7b1RwMkTA5XdQUhtv2kKTpxIupJuQsYsxvoF2TrvP
	 eha2U2XIF/V2LWl9VPPmrTD8YpM7v8VJudWqNOeTvSL1zDaB36FKCkn1RSJzgzegZZ
	 nN/QGcCmay3QVdEAsXsouNosmg/BKYCG9/lqUw9fHq99uGPdm//TdUShViPibrj5od
	 nso2+KyBC+ptw==
Subject: Re: [PATCH net v3 1/5] skbuff: add skb_clear_encap()
From: netdev-bot+sashiko@kernel.org
To: kyuwoncho18@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, dsahern@kernel.org, idosch@nvidia.com, willemb@google.com,
 horms@kernel.org, i.maximets@ovn.org, jbenc@redhat.com, ecree@solarflare.com,
 ecree.xilinx@gmail.com, jesse@kernel.org, julius@bairaktaris.de,
 andrew+netdev@lunn.ch, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, john.fastabend@gmail.com,
 sdf@fomichev.me, david.lebrun@uclouvain.be, alex.aring@gmail.com,
 nhudson@akamai.com, mtottenh@akamai.com, aglasgal@akamai.com,
 m.xhonneux@gmail.com, netdev@vger.kernel.org, bpf@vger.kernel.org
Date: Thu, 17 Dec 2026 16:13:44 +0000
Message-ID: <179752402445.3147.5668784005343265554@kernel.org>
In-Reply-To: <ff5d1c5c2cde5e1296dbdf2afeb02c4bc127b284.1797260836.git.kyuwoncho18@gmail.com>
References: <ff5d1c5c2cde5e1296dbdf2afeb02c4bc127b284.1797260836.git.kyuwoncho18@gmail.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] Concern: "skbuff: add skb_clear_encap()" converts only
  skb_carve_reset_headers().
- [Low] Concern: skb_clear_encap() (include/linux/skbuff.h:2988) zeroes
  inner_protocol but leaves inner_network_header alone.

--

skbuff: add skb_clear_encap()

This adds skb_clear_encap(), which clears skb->encapsulation,
encap_hdr_csum and inner_protocol, and resets inner_protocol_type. The
inner header offsets are left as they are. skb_carve_reset_headers() is
converted to use the new helper.

> diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
> index cf6a8e64b4031..c5c7e5e8cb717 100644
> --- a/include/linux/skbuff.h
> +++ b/include/linux/skbuff.h
> @@ -2985,6 +2985,14 @@ static inline void skb_reset_inner_headers(struct sk_buff *skb)
>  	skb->inner_transport_header = skb->transport_header;
>  }
>  
> +static inline void skb_clear_encap(struct sk_buff *skb)
> +{
> +	skb->encapsulation = 0;
> +	skb->encap_hdr_csum = 0;
> +	skb->inner_protocol = 0;
> +	skb->inner_protocol_type = ENCAP_TYPE_ETHER;
> +}

[Severity: Low]

The commit message says "The cleared protocol and encapsulation fields
keep them inactive". Is that accurate for
skb_inner_network_header_was_set()? That check only looks at the
offset:

include/linux/skbuff.h:skb_inner_network_header_was_set() {
	return skb->inner_network_header > 0;
}

mpls_gso_segment() gates on that check and then uses inner_protocol
directly:

net/mpls/mpls_gso.c:mpls_gso_segment() {
	...
	if (!skb_inner_network_header_was_set(skb))
		goto out;
	...
	skb->protocol = skb->inner_protocol;
	...
}

If skb_clear_encap() runs and the offset is still set, MPLS GSO would
take the inner path with protocol 0.

This doesn't seem to change behaviour in practice:

- skb_mpls_push() rebuilds the record when inner_protocol is 0, and
  mpls_xmit() always sets both fields.
- With protocol 0, skb_mac_gso_segment() returns -EINVAL. The skip path
  returns the same result.
- bpf_skb_adjust_room() rejects anything other than ETH_P_IP and
  ETH_P_IPV6, so the later bpf_skb_net_shrink() change in the series
  cannot clear a valid MPLS record.

Could the changelog wording be tightened? Or could a comment above
skb_clear_encap() say that callers which destroy the referenced bytes
must zero the inner offsets themselves?

> +
>  static inline int skb_mac_header_was_set(const struct sk_buff *skb)
>  {
>  	return skb->mac_header != (typeof(skb->mac_header))~0U;
> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index 8ac7ad1378a12..aec663a3ff4d9 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c
> @@ -7050,8 +7050,7 @@ static void skb_carve_reset_headers(struct sk_buff *skb)
>  	skb->inner_mac_header = 0;
>  	skb->inner_network_header = 0;
>  	skb->inner_transport_header = 0;
> -	skb->inner_protocol = 0;
> -	skb->encapsulation = 0;
> +	skb_clear_encap(skb);

[Severity: Low]

skb_carve_reset_headers() is the only caller converted here, and it
already zeroed inner_protocol and encapsulation before this patch. On
its own, this patch leaves the decap paths alone. Those paths clear
only skb->encapsulation and leave a stale inner_protocol for
skb_mpls_push() and mpls_gso_segment().

Later patches in the series convert those paths:

- iptunnel_pull_offloads() in "ip_tunnel: clear encapsulation metadata
  on decapsulation".
- ipv6_srh_rcv() and ipv6_rpl_srh_rcv() in "ipv6: clear encapsulation
  metadata after SRH decapsulation".
- bpf_skb_clear_encap(), bpf_skb_net_shrink() and bpf_lwt_seg6_action()
  in "bpf: clear encapsulation metadata after decapsulation".

After the full series, xfrm_output_one() is the only site that still
clears just the bit:

net/xfrm/xfrm_output.c:xfrm_output_one() {
	...
			/* Inner headers are invalid now. */
			skb->encapsulation = 0;
	...
}

That looks intentional. It is an output-side step that removes no
headers. xfrm4_tunnel_encap_add() records inner headers only when
!skb->inner_protocol, and xfrm_output() falls back to software GSO when
inner_protocol is set in tunnel mode.

Could the changelog say that xfrm_output_one() is left alone on
purpose?

This isn't a bug, but the static bpf_skb_clear_encap() in
net/core/filter.c has almost the same name as the new helper and does
something different. It returns early when encapsulation is clear and
it adjusts the transport header. Would renaming one of them avoid
confusion?

>  
>  	if (skb->ip_summed == CHECKSUM_PARTIAL)
>  		skb->ip_summed = CHECKSUM_NONE;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797260836.git.kyuwoncho18%40gmail.com
