Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798907312;
	b=TaxAjFA5IquWwHJbTTUUsHEXG9qU0xVZZU7cXExAsILzEIB9EeNs8wTwycvRjKRP/g2S
	 E1rBYOZAydYO6JPT4WgieNN1PefPeN1IjWLuAaoJAnO50XL3sIhJpfZNc0kGi14qqvFVY
	 XHWof9iGNUkvSv34p6+5rNkCKFu9xLct6IyQZeugVpdCO/kVeleNb98jaw3XIW34WPL7u
	 Ho31CiMdGEkNyOVWcSW+cbBjsdgOwjVIDELUDx7LDzZSPOClUT2nD+1OFuBlbFiV3ug96
	 tF2t/ydr4QbiuPb9hvZpBdjOXaUlIih8Z29NWLPMqPj/tS3zJb1CZIOE6pKVfo+wP5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798907312;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7Lx4eIgMMzsALho+CI7YQxfwYAPcYmNQqhkFYBVHY8k=;
	b=FIA21+3pUqAdbEP90eNAQ0CeBHXK6alwUbyb1mNoweC+LOx7AN0Kt1ieCzOLMyeXQyEJ
	 CCgSGRgRunWiHXnzmtXA0cwe2OAxeTAEKM2CYUEZiTc/SCvAl8QoRj8zHtKtJrYR4yES5
	 nenSTwOmeq+qgWI/iAqpkijKa13zWMROjo5gyOitJ7Rd5/j5C9dMTDhIU8SJ+2CCSybME
	 TWrIo/GePNN5tv+DwcpAyoL24crcGqx3/+YbDM5+uTLxraVtP9taheWZXo5jRgE0sonQC
	 kYcxSHM1d/BkTFiDp+bVmF69DeXuTY4DvSCw9i5oQwPM1mdciS0cORwumppNzgAOC5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZKABi9Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E6B8606A31F
	for <bpf@vger.kernel.org>; Sat,  2 Jan 2027 16:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZKABi9Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B362D1F000C4;
	Sat,  2 Jan 2027 16:28:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798907311;
	bh=7Lx4eIgMMzsALho+CI7YQxfwYAPcYmNQqhkFYBVHY8k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dZKABi9Q0k20RrgWoD8rZVeRfpnTXfT+AWtXiTGjJzdjvXFBApvxgGdPF9qdX5XOz
	 S4WI7FYEWXrboWtNRf6d51QQODXi2NRR2Bc/MSmOjZiAIV/ynilgEW6rJGjbdm89yQ
	 n+YukmvdKBw2BWZhPeilEXmWLVQvtZUX1EWGnXyoeyxiDfi0X/Y8RYAsPuLrZfHz9X
	 RueY3Bo8NVzfktUEYKj2/jO94e+8RSn1aXvIosZcGXk96VETlCOG9FRHf6GPp7b3zP
	 HNPEFFYnPjSPHSKwdKggS1QqIQSkDko0Qd1YsqEh0zyif3ALZQnq8yGTXuiseJxzb+
	 m3ALCndv7tr9Q==
Message-ID: <sashiko-outbox-295638@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC bpf] bpf: Don't queue skbs with the shared tunnel
 metadata_dst
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vineet Thakran" <vineet789thakran@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20270102160058.3490621-1-vineet789thakran@gmail.com>
References: <20270102160058.3490621-1-vineet789thakran@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 16:28:31 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] net: __dev_queue_xmit() unclones shared md_dst before
  q->enqueue() BPF filters
- [High] bpf: gating md_dst unclone on q->enqueue misses non-qdisc
  queueing and cloning
- [High] net: cross-CPU TOCTOU options_len race in __dev_queue_xmit()
  tun_dst_unclone()
- [Medium] net: uncloning md_dst before __dev_xmit_skb() breaks
  bpf_skb_set_tunnel_opt()
- [Medium] bpf: per-packet unclone and call_rcu_hurry() on default L2
  GRE/ERSPAN devs
--

commit 5a895250f262725351110131cb787b5a6fc1d60e
Author: Vineet Thakran <vineet789thakran@gmail.com>

bpf: Don't queue skbs with the shared tunnel metadata_dst

This commit marks the per-CPU tunnel metadata_dst entries used by
bpf_skb_set_tunnel_key() with DST_METADATA_SHARED and unclones them via
skb_tunnel_info_unclone() in __dev_queue_xmit() when the transmit qdisc has
an enqueue callback.

> diff --git a/net/core/dev.c b/net/core/dev.c
> index 307c78b6cd80d..1dd1d7e649862 100644
> --- a/net/core/dev.c
> +++ b/net/core/dev.c
> @@ -5069,6 +5069,13 @@ int __dev_queue_xmit(struct sk_buff *skb, struct n=
et_device *sb_dev)
> =20
>  	trace_net_dev_queue(skb);
>  	if (q->enqueue) {
> +		if (skb_dst(skb) && (skb_dst(skb)->flags & DST_METADATA_SHARED) &&
> +		    !skb_tunnel_info_unclone(skb)) {
> +			dev_core_stats_tx_dropped_inc(dev);
> +			kfree_skb(skb);
> +			rc =3D -ENOMEM;
> +			goto out;
> +		}
>  		rc =3D __dev_xmit_skb(skb, q, dev, txq);
>  		goto out;
>  	}

[Severity: High]
Does uncloning before __dev_xmit_skb() miss shared md_dst entries attached
inside q->enqueue()?

Classful and filterable egress qdiscs such as sch_prio (prio_classify() ->
tcf_classify_qdisc()) run cls_bpf and act_bpf filters inside q->enqueue(),
where bpf_skb_set_tunnel_key() and bpf_skb_set_tunnel_opt() are allowed.
Because the check here has already passed, the skb is queued while still
pointing at the per-CPU md_dst.

A later packet on that CPU then overwrites the queued skb's tunnel
parameters, and when another CPU dequeues it in sch_direct_xmit() after
releasing root_lock, dev_hard_start_xmit() races locklessly with those
writes.

[Severity: High]
Can an skb still be queued or cloned with the shared per-CPU md_dst when
q->enqueue is NULL?

Devices with IFF_NO_QUEUE and netif_keep_dst(), such as loopback
(loopback_xmit() -> __netif_rx()) or a noqueue IFB device (ifb_xmit()
queueing onto txp->rq for ifb_tasklet), bypass the q->enqueue branch and
defer the skb with DST_METADATA_SHARED still attached.

In the no-queue path itself, validate_xmit_skb() segments GSO packets into
multiple skbs sharing the same per-CPU md_dst, so transmitting the first
segment can invoke outer egress BPF on the same CPU and overwrite md_dst
before later segments are sent.

BPF_PROG_TYPE_LWT_XMIT (run_lwt_bpf() re-enabling BH before neigh_output()
and arp_queue) and bpf_clone_redirect() (skb_clone() sharing md_dst across
__bpf_redirect()) also leave the shared per-CPU md_dst exposed.

Allocating a per-skb metadata_dst in the BPF tunnel helpers, as commit
552253ba07f6 ("net: xfrm: interface: restore dst_orig on every xfrm
interface") did for xfrm, would cover all of these paths.

[Severity: High]
Can tun_dst_unclone() race with the owner CPU and cause an out-of-bounds
read of up to 252 slab bytes?

If an skb carrying CPU0's per-CPU md_dst reaches __dev_queue_xmit() on CPU1
(for example via loopback/RPS or LWT_XMIT), tun_dst_unclone() reads
md_dst->u.tun_info.options_len twice across metadata_dst_alloc() without
synchronization:

CPU0                          CPU1
bpf_skb_set_tunnel_key()
  md_dst[0] options_len =3D 0
  defers skb (loopback/RPS)
                              __dev_queue_xmit()
                                tun_dst_unclone()
                                  md_size =3D ...options_len (0)
                                  new_md =3D metadata_dst_alloc(0, ...)
bpf_skb_set_tunnel_opt()
  md_dst[0] options_len =3D 252
                                  new_md->u.tun_info =3D md_dst->u.tun_info
                                    <-- options_len=3D252 in 0-byte slab

Downstream consumers such as geneve_build_header() then read
new_md->u.tun_info.options_len bytes past the end of the allocated slab
object, leaking adjacent kernel heap memory into outgoing tunnel headers or
triggering a KASAN crash.

[Severity: Medium]
Will uncloning before __dev_xmit_skb() cause a regression for
bpf_skb_set_tunnel_opt() in egress qdisc filters?

bpf_skb_set_tunnel_opt() returns -EINVAL unless skb_tunnel_info(skb) equals
&this_cpu_ptr(md_dst)->u.tun_info.

If a clsact or tcx egress program calls bpf_skb_set_tunnel_key() and a
downstream egress qdisc cls_bpf filter calls bpf_skb_set_tunnel_opt() inside
q->enqueue(), replacing skb->dst with a private metadata_dst here makes
bpf_skb_set_tunnel_opt() always fail with -EINVAL.

[Severity: Medium]
What about the per-packet allocation and call_rcu_hurry() overhead on
default L2 GRE and ERSPAN devices?

Unlike vxlan and geneve, ipgre_tap_setup(), erspan_setup(),
ip6gre_tap_setup(), and ip6erspan_tap_setup() call ether_setup() without
setting IFF_NO_QUEUE, so they attach a default qdisc (fq_codel or
pfifo_fast) with a non-NULL q->enqueue out of the box.

Both default qdiscs set TCQ_F_CAN_BYPASS and transmit directly via
sch_direct_xmit() in __dev_xmit_skb() when empty, yet uncloning before
__dev_xmit_skb() forces metadata_dst_alloc() on every packet even when
nothing is enqueued.

When tunnel encapsulation drops the last reference via skb_scrub_packet() ->
skb_dst_drop(), dst_release() queues a non-lazy call_rcu_hurry() callback on
every packet, turning zero-allocation TX into per-packet slab allocation and
RCU callback overhead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102160058.3490=
621-1-vineet789thakran@gmail.com?part=3D1
