Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354588;
	b=DHfKZvQ5szdO8QlxTL2h95j3YloH15tIHdhie820Idtu9al1r/yY1FyZs5SdTDTqQ6FQ
	 lLyH+PNR69wOTBPWZ1pNpC7AoIyeluRpJI6Vj06f0htOkEL80MN45iDMG6fOHW1e1lRs5
	 wM6nVhGFJtvVSwy+/Yg6ZIrY3iL8UTZ8ZO4RB2r4AQnVSynyrMvtvGT+kPs1DZ3Jib5pP
	 bABuDIF7VXfgrsXTUSMBTIBanL2Z64yZracGFGmj6QTaFcyhYyfJn/bEinWLQY9wHgUkm
	 g3K1mjKfFKDkfERRBH1ZxP2egtfWus3GiYhxtGpk4aVMIyggMQfuGplsJ+IMmsncthw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354588;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=cgIZc+smUpvc3Cq5FAropJT2832VSMTPyYN2drykR+s=;
	b=wjoEyu9Exz2aBKv7lZoWT/d2naL/8ttpvd7GlvG7MoweTXBsWetLupGqJd9E5d5ORWup
	 JZtIf9z51xnTCkFrTVnopNPAjvw3dS89P3bRxg4TI3f5kEpG4RFifBnfoiJ8+8DIfBP0n
	 HYO05WUgO0jDi8NHmal6IRwr1E2eyzYFj9iVKZIkOj96OczKTG+rO+NXxT7MQR1fj4VOM
	 O9/cH27N7yc5HihFdkF8RIcxB5MjHhW+UTXGuEPPT4EPt6FsQqmfOP0sgLRP3p4jERnnZ
	 jJN3gtzUVf8EdWdUEXHQWLRKEXp7DktUkEyigQakcIVCL+ERUC0M+ZNwypxpIe9t8Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1g4.org;
	spf=pass smtp.mailfrom=1g4.org;
	dkim=pass header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=fD6cxrbN;
	arc=none smtp.remote-ip=109.224.244.119
Received: from mail-244119.protonmail.ch (mail-244119.protonmail.ch [109.224.244.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C11606A32F
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 03:23:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53C11606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=1g4.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1g4.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=fD6cxrbN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1g4.org;
	s=protonmail; t=1796354585; x=1796613785;
	bh=cgIZc+smUpvc3Cq5FAropJT2832VSMTPyYN2drykR+s=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=fD6cxrbNaaKgDN+he+bpDcRlu90gdxc6niamYPQRg6AJGOMV3UUBnozA4ZveP/B0T
	 F+WkEvRiwJF7VHEJ0RySsp9WU2K1BYhP/ovknjU46pIG5rYwYd9oy+7JlsYdPJhTtH
	 i+GoAV3hgVBAAuiIOzYcBQj2qF+b6eDr//0R2xims6fm1ZnI6+Vy9EcGNJISZABNa7
	 u6OpKXRxciyWUMvwFIx7xmS0wzszlc2cqLoX2529K26aOhcbJSkhzd3bO67jM48b9c
	 bvr6zI1fWch6T3uFJ6TGTrytZhODLWH43v2B5MkrqqfY9vBbYbpAazDmv14mq5PTy1
	 nx1kLxl4G7Npg==
Date: Fri, 04 Dec 2026 03:23:00 +0000
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, "jiayuan.chen@linux.dev" <jiayuan.chen@linux.dev>, Eric Dumazet <edumazet@kernel.org>
From: Paul Moses <p@1g4.org>
Cc: bpf@vger.kernel.org, netdev@vger.kernel.org, daniel@iogearbox.net, martin.lau@linux.dev, john.fastabend@gmail.com, sdf@fomichev.me
Subject: Re: [PATCH bpf] bpf: Check and set TCP congestion control from the same name
Message-ID: <2R3IejGOudqccITwe2YD7Iz6tMgFlLhGy12eQ3HWVSx-QgFb0uWBGA_WKHCHq0967iKpsbRJL4sEpxGciBlGFKs6kwBBauQLCWEiza-qes8=@1g4.org>
In-Reply-To: <qVyjBs4fA87qgSvGbo9KspoEi9kwKcz8aWAk0pGKhtcga_57xW_R4fOeieK1HnoWP5TmgZbXBUXzXzk9jFtMvkvoBjLLsuJpnrfIQII52KU=@1g4.org>
References: <20261130065659.621451-1-p@1g4.org> <DNASOXUN4KAE.1IJL3LGF4E1DO@gmail.com> <qVyjBs4fA87qgSvGbo9KspoEi9kwKcz8aWAk0pGKhtcga_57xW_R4fOeieK1HnoWP5TmgZbXBUXzXzk9jFtMvkvoBjLLsuJpnrfIQII52KU=@1g4.org>
Feedback-ID: 8253658:user:proton
X-Pm-Message-ID: 860211a5a16fbc89252b66de6e722ecd9da3e90d
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Thursday, December 3rd, 2026 at 12:01 AM, Paul Moses <p@1g4.org> wrote:

> On Wednesday, December 2nd, 2026 at 9:59 PM, Alexei Starovoitov <alexei.s=
tarovoitov@gmail.com> wrote:
>=20
> > On Sun, Nov 29, 2026 at 10:57 PM Paul Moses <p@1g4.org> wrote:
> > > BUG: KASAN: invalid-free in tcp_cdg_release+0x38/0xac
> >
> > A route with "congctl cdg" gives the same splat without a race.
> > tcp_ca_dst_init() replaces icsk_ca_ops and keeps the state of the old c=
c:
> >
> > =09=09bpf_module_put(icsk->icsk_ca_ops, icsk->icsk_ca_ops->owner);
> > =09=09icsk->icsk_ca_dst_locked =3D tcp_ca_dst_locked(dst);
> > =09=09WRITE_ONCE(icsk->icsk_ca_ops, ca);
> >
> > icsk_ca_priv[2] is ca->gradients in cdg.
> > With TCP_FASTOPEN_CONNECT and TCP_FASTOPEN_NO_COOKIE:
> >
> >   connect()              TCP_SYN_SENT, tcp_connect() is deferred
> >   setsockopt("bpf_cc")   ->init() sets icsk_ca_priv[2] =3D X
> >                          icsk_ca_initialized =3D 1
> >   write()                tcp_ca_dst_init() sets icsk_ca_ops =3D cdg
> >   SYN-ACK                tcp_init_transfer() skips tcp_cdg_init()
> >   close()                tcp_cdg_release() does kfree(X)
> >
> > tcp_ca_openreq_child() doesn't clear icsk_ca_priv either.
> > bpf_cc->set_state() can write it in tcp_disconnect() before listen().
> > The child gets a copy and tcp_cdg_init() doesn't reset ca->tail.
> > With tail =3D=3D 255 tcp_cdg_grad() writes past the end of ca->gradient=
s.
> >
> > Both should reset icsk_ca_priv and icsk_ca_initialized like
> > tcp_reinit_congestion_control() does.
> >
> > pw-bot: cr
> >
>=20
> Oh wow, thanks.
>=20
> tcp_ca_openreq_child fix looks dependent on this, should it be one series=
 or count on
> it being merged by the time I finish and describe dependency in cover?
>=20
> https://lore.kernel.org/bpf/20261130041156.295524-1-jiayuan.chen@linux.de=
v/
>=20

Unless Eric or someone else is still working on this, I'll take a stab
at it.

Can we restrict bpf_setsockopt(TCP_CONGESTION) to .init for BPF CAs?
Does anything need it from the other callbacks?

It's not just cubic, I also got the highspeed splat below.

https://lore.kernel.org/netdev/20261109172356.3113732-1-edumazet@kernel.org=
/

Unable to handle kernel paging request at virtual address ffff70011033cb63
KASAN: probably wild-memory-access in range [0xffff8008819e5b18-0xffff80088=
19e5b1f]
Mem abort info:
  ESR =3D 0x0000000096000005
  EC =3D 0x25: DABT (current EL), IL =3D 32 bits
  SET =3D 0, FnV =3D 0
  EA =3D 0, S1PTW =3D 0
  FSC =3D 0x05: level 1 translation fault
Data abort info:
  ISV =3D 0, ISS =3D 0x00000005, ISS2 =3D 0x00000000
  CM =3D 0, WnR =3D 0, TnD =3D 0, TagAccess =3D 0
  GCS =3D 0, Overlay =3D 0, DirtyBit =3D 0
swapper pgtable: 4k pages, 48-bit VAs, pgdp=3D0000000042256000
[ffff70011033cb63] pgd=3D0000000000000000, p4d=3D000000013f5ed003, pud=3D00=
00000000000000
Internal error: Oops: 0000000096000005 [#1]  SMP
Modules linked in:
CPU: 0 UID: 0 PID: 54 Comm: ca_highspeed Not tainted 7.4.0-rc5+ #10 PREEMPT=
=20
Hardware name: linux,dummy-virt (DT)
pstate: 60400005 (nZCv daif +PAN -UAO -TCO -DIT -SSBS BTYPE=3D--)
pc : hstcp_cong_avoid+0xec/0x898
lr : tcp_ack+0x2b3c/0x4568
sp : ffff800084317450
x29: ffff8000843174a0 x28: 1ffff00010862ec7 x27: ffff800084317638
x26: 1fffe00001a132b2 x25: ffff00000d099590 x24: ffff800084317620
x23: ffff00000d098dc0 x22: 0000000000041404 x21: 0000000000000001
x20: ffff8000821dc680 x19: 0000000000000003 x18: 0000000052efde4c
x17: 1ffff0011033cb63 x16: 00000000ffffffff x15: ffff8000819e5b20
x14: 1fffe00001a132bd x13: ffff00000d0995e8 x12: 0000000000000000
x11: 1fffe00001a132cf x10: ffff00000d09967c x9 : dfff800000000000
x8 : ffff8008819e5b18 x7 : 0000000000000000 x6 : 0000000000000000
x5 : ffff800084317620 x4 : 00000000000008a0 x3 : 0000000000041404
x2 : 0000000000000001 x1 : 000000001dcf62c9 x0 : ffff00000d098dc0
Call trace:
 hstcp_cong_avoid+0xec/0x898 (P)
 tcp_ack+0x2b3c/0x4568
 tcp_rcv_established+0xe34/0x2250
 tcp_v4_do_rcv+0x198/0xab0
 tcp_v4_rcv+0x15b4/0x1d68
 ip_protocol_deliver_rcu+0xb8/0x2b0
 ip_local_deliver_finish+0x248/0x498
 NF_HOOK+0x18c/0x1f0
 ip_local_deliver+0xfc/0x160
 ip_rcv_finish+0xd8/0xf8
 NF_HOOK+0x18c/0x1f0
 ip_rcv+0x74/0x98
 __netif_receive_skb_one_core+0xb4/0xd8
 __netif_receive_skb+0x28/0x110
 process_backlog+0x3fc/0xed0
 __napi_poll+0x9c/0x420
 net_rx_action+0x3b8/0x850
 handle_softirqs+0x30c/0xc20
 __do_softirq+0x18/0x20
 ____do_softirq+0x14/0x28
 call_on_irq_stack+0x30/0x58
 do_softirq_own_stack+0x20/0x30
 do_softirq+0x88/0xe8
 __local_bh_enable_ip+0x190/0x258
 __dev_queue_xmit+0xaf4/0x1bd8
 ip_finish_output2+0x884/0xaf8
 __ip_finish_output+0xbc/0x238
 ip_finish_output+0x24/0x278
 ip_output+0x1b0/0x2a8
 ip_local_out+0xb0/0xd8
 __ip_queue_xmit+0xa40/0x12e8
 ip_queue_xmit+0x40/0x78
 __tcp_transmit_skb+0x14d8/0x2a90
 __tcp_send_ack+0x1f8/0x4f0
 tcp_send_ack+0x48/0x78
 __tcp_cleanup_rbuf+0x1d4/0x358
 tcp_cleanup_rbuf+0x94/0x430
 tcp_recvmsg_locked+0x157c/0x17e0
 tcp_recvmsg+0x180/0x380
 inet_recvmsg+0xa4/0xc0
 sock_recvmsg+0xc0/0x140
 sock_read_iter+0x128/0x1a0
 vfs_read+0x2f4/0x3e0
 ksys_read+0xac/0x128
 __arm64_sys_read+0x84/0xa0
 do_el0_svc+0x134/0x1e0
 el0_svc+0x40/0x100
 el0t_64_sync_handler+0x40/0x100
 el0t_64_sync+0x154/0x158
Code: d000250f 912c81ef 8b100de8 d343fd11 (38e96a31)
---[ end trace 0000000000000000 ]---
Kernel panic - not syncing: Oops: Fatal exception in interrupt
-------------------------------------------------------------------
watchdog: BUG: soft lockup - CPU#1 stuck for 26s! [swapper/1:0]
Modules linked in:
irq event stamp: 65975
hardirqs last  enabled at (65974): [<ffff800081718834>] arm64_exit_to_kerne=
l_mode_preempt+0x24/0x30
hardirqs last disabled at (65975): [<ffff800081716d4c>] el1_interrupt+0x24/=
0x58
softirqs last  enabled at (14116): [<ffff8000800102a0>] __do_softirq+0x18/0=
x20
softirqs last disabled at (14141): [<ffff8000800102a0>] __do_softirq+0x18/0=
x20
CPU: 1 UID: 0 PID: 0 Comm: swapper/1 Not tainted 7.4.0-rc5+ #9 PREEMPT=20
Hardware name: linux,dummy-virt (DT)
pstate: 20400005 (nzCv daif +PAN -UAO -TCO -DIT -SSBS BTYPE=3D--)
pc : cubictcp_cong_avoid+0x538/0xb60
lr : cubictcp_cong_avoid+0x424/0xb60
sp : ffff800084327430
x29: ffff800084327450 x28: ffff00000d989608 x27: 0000000000000000
x26: 1fffe00001b312c1 x25: 0000000000000002 x24: 0000000000000000
x23: 00000000b33cdfee x22: ffff00000d98960c x21: dfff800000000000
x20: 0000000000000001 x19: ffff00000d988dc0 x18: 00000000c282dd2b
x17: 1fffe00001b314a5 x16: 0000000000000007 x15: dfff800000000000
x14: 0000000000000002 x13: 0000000000000003 x12: ffff8000821bd280
x11: ffff00000d9895e8 x10: 0000000000000000 x9 : 0000000000000000
x8 : 0000000000000000 x7 : 0000000000000000 x6 : 0000000000000000
x5 : ffff800084327620 x4 : 0000000000000155 x3 : 0000000000045706
x2 : 0000000000000001 x1 : 00000000c283962b x0 : 0000000000000000
Call trace:
 cubictcp_cong_avoid+0x538/0xb60 (P)
 tcp_ack+0x2b3c/0x4568
 tcp_rcv_established+0x508/0x2250
 tcp_v4_do_rcv+0x198/0xab0
 tcp_v4_rcv+0x15b4/0x1d68
 ip_protocol_deliver_rcu+0xb8/0x2b0
 ip_local_deliver_finish+0x248/0x498
 NF_HOOK+0x18c/0x1f0
 ip_local_deliver+0xfc/0x160
 ip_rcv_finish+0xd8/0xf8
 NF_HOOK+0x18c/0x1f0
 ip_rcv+0x74/0x98
 __netif_receive_skb_one_core+0xb4/0xd8
 __netif_receive_skb+0x28/0x110
 process_backlog+0x3fc/0xed0
 __napi_poll+0x9c/0x420
 net_rx_action+0x3b8/0x850
 handle_softirqs+0x30c/0xc20
 __do_softirq+0x18/0x20
 ____do_softirq+0x14/0x28
 call_on_irq_stack+0x30/0x58
 do_softirq_own_stack+0x20/0x30
 __irq_exit_rcu+0xec/0x2a8
 irq_exit_rcu+0x18/0x78
 el1_interrupt+0x3c/0x58
 el1h_64_irq_handler+0x14/0x20
 el1h_64_irq+0x78/0x80
 default_idle_call+0x98/0xb0 (P)
 do_idle+0xdc/0x1b8
 cpu_startup_entry+0x60/0x80
 secondary_start_kernel+0x1d4/0x208
 __secondary_switched+0x74/0x78
Kernel panic - not syncing: softlockup: hung tasks


