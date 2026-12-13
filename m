Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179224;
	b=TJ+cLtyp0cQZ/H1/mwFsJZ/Ksgc6N7Le+hBQjsxiCEIMcSPr//FqWzjbF1r/dDkjor1s
	 Mvj3BqEqskpSngscm3197EurMCyJqv6cdLY0IS4DnSIFIPQa9QPrbStEvvMz2xrUlX6WT
	 MQ7/4NT1rIYHrLWWJ3LFpabkGm4ySPii0CEoKT+mjmCkWP+RrJBFP2vPiDo5ztCqKtfqd
	 JBMvad2SOOZf8ndE4is3uSfw6uEfnQsZ0191Y03+5VkFcuXXSTwKPkDAxJIT5LhXIAkdo
	 7umao6tHOkXcucSKuRiEGg/nV04oOD/fhwpl7up3wa8gNI8Auhy4O+Jqrk3tt6hIAqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179224;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=NzKDFow6EgRQ0591eaR4eVj2lqiaKBvtsBBOYlonx64=;
	b=rdGLzAFKxFP95EI8HUfBJkui5Ne/+BtXnZgGkbn+UyEubsWHQb2wmRJDMDSs6cpmsGf6
	 y8yJWfXsUOFWFwB/yoSE1WBrFmm70ywVUZXdrfbwXKYDh6E2ck0xwCZvDfQhGf5w+ZcVX
	 edZS72pFVO8WXtlJNiKu5u/VVtvgUmWsrRDRzuU8gQkxzz8T53Aohhz2UrngbcZbQh6KD
	 hwkSVamHwSChAmlhrbHj9w/WqXKjtHlU2s5p+DF0R3dBYpAajoFdDkWLgH8nmoMTef3qw
	 /1znzIkOwgKB0rLDHihKv7sFdJUNbMum/1gMw7CK12zIN+AqtuOInHbhiz39YfnXomQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYhXutqg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1527606A31D;
	Sun, 13 Dec 2026 16:27:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYhXutqg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7B551F00936;
	Sun, 13 Dec 2026 16:27:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179224;
	bh=NzKDFow6EgRQ0591eaR4eVj2lqiaKBvtsBBOYlonx64=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VYhXutqgG8AKJJjujH3bq3r1xlbbcm+AE4mwHCpeNT5v1cbbyORIoavvQYZj6fiKF
	 Lcj6EnsAm+oXNZfHTKMp5tpuMsRel6VxwKlLSJ07eUo7DrkUpPekgKaqVpaVrHWxVv
	 5te+5k+ZT8SmxF++KOudygUh4R984AzV7UZjUTmWOLkdOX+vX8gFXttrWCrbhmI9Dk
	 pMAW/EvjcNX+tAHaq0fOT2InxF5rNsjHSrSKghPs3/g43Syj9xxvbh7ETJsG1xySZg
	 LmvHQO/DFnx6YP7dj6of5QpHelkf0XYkdwHAZpSORpLgcbpYQLAAlFqXq0SBoxfz4Z
	 3g9wfbs2Ewk0w==
Subject:
 Re: [PATCH net v2 5/5] bpf: clear encapsulation metadata after decapsulation
From: netdev-bot+sashiko@kernel.org
To: kyuwoncho18@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, dsahern@kernel.org, idosch@nvidia.com, willemb@google.com,
 horms@kernel.org, i.maximets@ovn.org, jbenc@redhat.com, ecree@solarflare.com,
 ecree.xilinx@gmail.com, julius@bairaktaris.de, andrew+netdev@lunn.ch,
 ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, john.fastabend@gmail.com, sdf@fomichev.me,
 david.lebrun@uclouvain.be, alex.aring@gmail.com, nhudson@akamai.com,
 m.xhonneux@gmail.com, netdev@vger.kernel.org, bpf@vger.kernel.org
Date: Sun, 13 Dec 2026 16:27:02 +0000
Message-ID: <179717922244.3136.9445191879335004441@kernel.org>
In-Reply-To: <e345da1051735dd38570d067b0b5e1f7aba7a0a4.1797024885.git.kyuwoncho18@gmail.com>
References: <e345da1051735dd38570d067b0b5e1f7aba7a0a4.1797024885.git.kyuwoncho18@gmail.com>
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

- [Medium] The commit message says the patch makes the kernel "always
  call skb_clear_encap() for an adjust-room decapsulation".

--

bpf: clear encapsulation metadata after decapsulation

This patch makes bpf_skb_clear_encap() always call skb_clear_encap(). The
transport header is still promoted only when skb->encapsulation is set.
It also switches the End.DT6 path in bpf_lwt_seg6_action() from clearing
only skb->encapsulation to calling skb_clear_encap().

Closes: https://lore.kernel.org/netdev/179680550482.3148.3977482052125443948@kernel.org/

> diff --git a/net/core/filter.c b/net/core/filter.c
> index 4e1e1b71049cd..84f26e256206b 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c
> @@ -3783,13 +3783,12 @@ static void bpf_skb_clear_encap(struct sk_buff *skb, u32 off)
>  {
>  	int thoff;
>  
> -	if (!skb->encapsulation)
> -		return;
> -
> -	thoff = max(skb->inner_transport_header, skb->transport_header) -
> -		skb_headroom(skb);
> -	skb_set_transport_header(skb, max_t(int, thoff, off));
> -	skb->encapsulation = 0;
> +	if (skb->encapsulation) {
> +		thoff = max(skb->inner_transport_header,
> +			    skb->transport_header) - skb_headroom(skb);
> +		skb_set_transport_header(skb, max_t(int, thoff, off));
> +	}
> +	skb_clear_encap(skb);
>  }

[Severity: Medium]

The commit message says the patch will "always call skb_clear_encap() for
an adjust-room decapsulation". Is that true when a decap passes only
BPF_F_ADJ_ROOM_DECAP_L3_IPV4 or BPF_F_ADJ_ROOM_DECAP_L3_IPV6?

In bpf_skb_net_shrink(), the L3 flags alone are enough for the shrink to
be handled as a decap:

	bool decap = flags & BPF_F_ADJ_ROOM_DECAP_L3_MASK;
	...
	if (decap) {
		/* Match skb->protocol to new outer l3 protocol */
		...
		if (skb_valid_dst(skb))
			skb_dst_drop(skb);
	}

However, both callers of bpf_skb_clear_encap() require the L4 or IPXIP
decap flags. Here is the non-GSO branch:

		if ((flags & (BPF_F_ADJ_ROOM_DECAP_L4_MASK |
			      BPF_F_ADJ_ROOM_DECAP_IPXIP_MASK)) &&
		    (!xo || (xo->flags & CRYPTO_DONE)))
			bpf_skb_clear_encap(skb, off);

The GSO branch uses the same flag check before it calls
bpf_skb_clear_encap().

The flag validation at the top of bpf_skb_net_shrink() accepts all of
BPF_F_ADJ_ROOM_DECAP_MASK, so passing only an L3 flag is valid. The uAPI
text in include/uapi/linux/bpf.h describes these flags as indicating "the
new IP header version after decapsulating the outer IP header".

On a non-GSO skb, iptunnel_handle_offloads() clears skb->encapsulation but
leaves inner_protocol and inner_network_header set. If a tc program strips
the outer IP header using only the L3 flag, that record is kept.

After two such decaps of nested IP-in-IP, could inner_network_header end
up pointing before skb->data? skb_mpls_push() would keep it, since
inner_protocol is non-zero. That looks like the negative-offset path
described in the sibling ip_tunnel patch of this series.

The uAPI text also says the L3 flags "only trigger a protocol change
without clearing any tunnel-specific GSO flags". That sentence covers GSO
flags, though, not inner_protocol.

Should the L3-only decap path also clear the stale non-GSO encap record?
Or should the commit message say that this case is deliberately left out?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797024885.git.kyuwoncho18%40gmail.com
