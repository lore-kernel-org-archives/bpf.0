Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524029;
	b=VKxVpbQUlNCZvHA9+bPerCE9d/SU5R8+DJveww1Gshg8LKrNh04lE0ve30UJPT+gJize
	 5aHScYRnYg4da5eqe+rqU1ivZkseWLNd/lZonhkZs842K+uF6WbabsTrTbOT+0r2genlc
	 1V4rib1T1HYR+95cCzooxQr7U2/4KQd74GlrZ1wKTp2FHfJM22JmlHUaBTj2BAz1/x2Kj
	 /H/OJXkWZpSYV3+bPUQBCuxj80LV8dOB5UrPa/keomnoMc9V4RYbmYxTRE8zJebTdK6cP
	 DX6+LnV7TFMiEfm9kL2ddNK/aZAm9iFPrJSxP//hXo4lKpt5dORN6V0kzQWx9t0Z4nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524029;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VPHa/UYmTbVgkVsk1i58Bcujdz4nQ+xywys4qBlk0w4=;
	b=yPAkVL5HJtPxN7OjcahLOaR4i72/4uSHC5wVZ1E9C5rGQ8EmENHH1GA3N8D/yc7Lfqsn
	 TJLt3D+yD57P/jh1WbERWwPGxReObwDvd1A5cagi1IKIEpyAKlq6UmaSYKJ4Uie/BhtmE
	 cSENsF67z1qtBiYkxJwvspO+2WmUUZ9ZLOFWfurCuVwK+9i9B6gJ96YBH+WcRDjensQOb
	 sEI85vtRztDPQYFtOjs8KvCNn4pmBt+jEx3+bfk+N+0ssTyIZk8MybF1CAGmmTzcQN7Ks
	 pQNRBSjt18hxvZdPup/xIM1kiSX0ZTvaUyLh/bTtT2LcHgfvSjy9shbP8EIwHX6Ydog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="egS/Yd30";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED74606A32D;
	Thu, 17 Dec 2026 16:13:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=egS/Yd30
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BF801F000DE;
	Thu, 17 Dec 2026 16:13:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524029;
	bh=VPHa/UYmTbVgkVsk1i58Bcujdz4nQ+xywys4qBlk0w4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=egS/Yd30viIxfe86HHOYgZUlwsxtMrd8ehWoAQVIX7KIE4quQKCgPlMepIitnGag3
	 6Pa4RTQEBySSrhjWt9rCZlVTmswpOvCFxFoyYTm5UU14vix0OWPEBch6eJVb8DEgxZ
	 2zI+EEsAqSdXwZpTBpm6lWqhkTESFBoA61oZ3Yihjw+8yhtgMcgGHkoGTmfSC6Msy1
	 h4qLEspI0HXmRttLiZ00BsJa7eTMyoS5g8/fjWaWvo6Uzi/Dh0I8dTimSqv7VJp2M6
	 heXagtlgWVNr4rftJpC8FQ35hDys+MPJf8AKUA78R3SZ0xrd2/DMTcgfuRhaTl5b1l
	 wnnol+kW6A+4g==
Subject: Re: [PATCH net v3 2/5] geneve: restore inner protocol after GRO-hint
 decapsulation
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
Date: Thu, 17 Dec 2026 16:13:46 +0000
Message-ID: <179752402692.3147.14438645344993340274@kernel.org>
In-Reply-To: <8dc29511d9b7d948a19834d200019ebd379fe5f5.1797260836.git.kyuwoncho18@gmail.com>
References: <8dc29511d9b7d948a19834d200019ebd379fe5f5.1797260836.git.kyuwoncho18@gmail.com>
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

- [Low] The commit message does not match what the code does at this
  commit.
- [Low] geneve: geneve_post_decap_hint() drops skb->inner_protocol_type

--

geneve: restore inner protocol after GRO-hint decapsulation

This patch saves skb->inner_protocol in geneve_udp_encap_recv() before
iptunnel_pull_header() is called. It then restores the value in
geneve_post_decap_hint() before the skb is marked as encapsulated again
for the nested UDP tunnel described by the GRO hint.

Closes: https://lore.kernel.org/netdev/179680550482.3148.3977482052125443948@kernel.org/

> Decapsulation now invalidates the inner protocol together with the outer
> encapsulation state.  Save it before the Geneve header is pulled and
> restore it before marking the remaining tunnel metadata valid.

[Severity: Low]
Is this sentence accurate for the tree this patch applies to?

At this commit, iptunnel_pull_header()->__iptunnel_pull_header() calls
pskb_may_pull_reason(), skb_pull_rcsum(), skb_clear_hash_if_not_l4(),
__vlan_hwaccel_clear_tag(), skb_set_queue_mapping(), skb_scrub_packet()
and iptunnel_pull_offloads(). None of them write skb->inner_protocol.
iptunnel_pull_offloads() only clears the encapsulation bit:

include/net/ip_tunnels.h:iptunnel_pull_offloads() {
    ...
	skb->encapsulation = 0;
	return 0;
}

As a result, skb_set_inner_protocol(skb, nested_proto) in
geneve_post_decap_hint() writes back the value the skb already holds. The
change only takes effect once the following patch in the series, "ip_tunnel:
clear encapsulation metadata on decapsulation", makes
iptunnel_pull_offloads() call skb_clear_encap().

> Fixes: fd0dd796576e ("geneve: use GRO hint option in the RX path")

The Fixes tag points at the GRO-hint RX commit. However, software GSO only
drops GRO-hinted packets after the ip_tunnel patch starts clearing
inner_protocol. Could the changelog mention that dependency? For example:
"The following patch makes iptunnel_pull_offloads() clear inner_protocol
via skb_clear_encap(); save it before ...".

Alternatively, could this change be squashed into the ip_tunnel patch? That
would make the dependency explicit for reviewers and stable backporters.
Without it, a backporter who picks the ip_tunnel patch alone would break
GRO-hinted Geneve GSO.

The ordering within the series is fine for bisection, since this patch
lands before the ip_tunnel change. Not restoring encap_hdr_csum also looks
harmless, because skb_udp_tunnel_segment() recomputes it from gso_type.

> diff --git a/drivers/net/geneve.c b/drivers/net/geneve.c
> index 0ab729f055ea0..ee60449ffdbdd 100644
> --- a/drivers/net/geneve.c
> +++ b/drivers/net/geneve.c

[ ... ]

> @@ -628,6 +628,7 @@ static int geneve_post_decap_hint(const struct sock *sk, struct sk_buff *skb,
>  	 * After stripping the outer encap, the packet still carries a
>  	 * tunnel encapsulation: the nested one.
>  	 */
> +	skb_set_inner_protocol(skb, nested_proto);
>  	skb->encapsulation = 1;

[Severity: Low]
Does this restore all of the inner protocol state, or only half of it?

skb->inner_protocol shares a union with skb->inner_ipproto, and
skb->inner_protocol_type says which member is valid. The new code in
geneve_udp_encap_recv() saves only the 16-bit inner_protocol.
skb_set_inner_protocol() then always sets skb->inner_protocol_type to
ENCAP_TYPE_ETHER.

The incoming GSO skb may carry ENCAP_TYPE_IPPROTO, for example from an
ipip, sit or ip6_tnl device with FOU/GUE encapsulation that called
skb_set_inner_ipproto(). In that case the IPPROTO_IPIP or IPPROTO_IPV6
byte is reinterpreted as an EtherType from here on. Consumers that
switch on inner_protocol_type then take the wrong branch. For example,
xfrm_get_inner_ipproto() skips its ENCAP_TYPE_IPPROTO case. It then
reads eth->h_proto from skb_inner_mac_header(), which points at an IP
header here, so xo->inner_ipproto is wrong. Offload drivers that check
inner_protocol_type would also misclassify the packet.

As far as I can tell, nothing in iptunnel_pull_header() clears
inner_protocol_type at this commit. Before this patch the type would
have survived decapsulation, so the forced ENCAP_TYPE_ETHER is new with
this change.

Getting such an skb into geneve_post_decap_hint() takes a narrow,
CAP_NET_ADMIN-only setup:

  - a collect_md Geneve TX device doing GSO partial, where
    geneve_build_skb() keeps the existing inner protocol because
    udp_tunnel_set_inner_protocol() sees double_encap;
  - Geneve options containing a GRO hint, supplied through tunnel
    metadata by BPF, OVS or nftables and copied by
    geneve_build_header();
  - a veth pair delivering the unsegmented GSO skb to a Geneve device
    with IFLA_GENEVE_GRO_HINT enabled.

Wire GRO, virtio_net_hdr_tnl_to_skb() and the hints generated by
geneve_build_gro_hint_opt() all use ENCAP_TYPE_ETHER, so the common
paths are fine.

Should geneve_udp_encap_recv() save inner_protocol_type as well? The
restore could then use skb_set_inner_ipproto() when the saved type was
ENCAP_TYPE_IPPROTO. Or would you rather reject GRO-hinted skbs whose
inner protocol type is not ENCAP_TYPE_ETHER?

[ ... ]

> @@ -701,6 +702,7 @@ static int geneve_udp_encap_recv(struct sock *sk, struct sk_buff *skb)
>  	}
>  
>  	opts_len = geneveh->opt_len * 4;
> +	nested_proto = skb->inner_protocol;
>  	if (iptunnel_pull_header(skb, GENEVE_BASE_HLEN + opts_len, inner_proto,
>  				 !net_eq(geneve->net, dev_net(geneve->dev)))) {
>  		dev_dstats_rx_dropped(geneve->dev);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797260836.git.kyuwoncho18%40gmail.com
