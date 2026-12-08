Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796707008;
	b=aEbvA5l+cZLt9jl/hak1tEhNcixkv4ukpSrLs29EPy/7dUewJ0MZg4g+LdRjmi5bazpy
	 b/LiDZh9PPOQoo3OzwzqE0cv6Zh4dFS480w7jMNfNL5uTuESDUAK6ZiFMmBtXxO3jnPzC
	 TnBAu1NNv8eOqGQ6pbXes4+35e9Hp2QuMuTzxi8OupZLXCu8dH1vASz9oztg5WJ9hN8w7
	 uDb6ZKcMzgVdjIzk7YfK4UTr30bbTjmZOJwwulbwabFYn5ao4/GAVY+A8Ocy0G/ZOnqe5
	 0TWa2rLxdDzuaaKv+QeZLxNdsfG/ZJoav0uXqRERLcYLfh6WDiMJNGzfcBTh4CFv27Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796707008;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=El4padiE0cfP4Yw0Qu9GNwuW1zN7sBmghRS1Ah+Z3K8=;
	b=rOcarw2wdbPMRC9zczUiHMWWPDOkLiZzg532YdHAzl0gYO2wqsy4229VDIWhfKjbE0jb
	 RP7aSvG95+3FornjxCBGpgMMXQ8NpAPU+tmopSFtmLMVfDrPi3GCTWMSnHttFCHi3/p1j
	 lchQ5ka7LnafFzWlQu66yzt9852t0HPGJ712MGcYhGXv21dyMKyvikgkEYAq12PAaOFOJ
	 oSHiVzK/tyOOMdNLeAnEBh5ygFMnH8P2ECfFC/HsxY6llQgwOXsfhWe7KIh3olo5hqb2y
	 Dw/qvF4vWAnSKxIyF399i0kupaE0Xj0N/WyYDQDztXT1nNAJLZEzlQrZMraXbg7ZjPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1g4.org;
	spf=pass smtp.mailfrom=1g4.org;
	dkim=pass header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=MncE+v7x;
	arc=none smtp.remote-ip=185.70.43.20
Received: from mail-4320.protonmail.ch (mail-4320.protonmail.ch [185.70.43.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDBE5606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 05:16:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDBE5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=1g4.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1g4.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=MncE+v7x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1g4.org;
	s=protonmail; t=1796707004; x=1796966204;
	bh=El4padiE0cfP4Yw0Qu9GNwuW1zN7sBmghRS1Ah+Z3K8=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=MncE+v7xCQKy8hY2i1DSv5RQ5Rbqzyx66jxcu/yCHZVRjfWHwm/j8PmeAfwgTo5jU
	 E/qHj2mY+sJQR59BmThIRhNniDAJn4IERiP/DDcGaLuj5WqE/2Xvyd5eX6XjXtTzfR
	 BCHkrX8/Nr8lJKAolmbL7Xns0TXYWNhnLvgEkngfGYZ7DW1HoftiI6d3ePzTUa6Oxj
	 D0i0re4pSG8TCpwbDcEG2Z6Oi+gBIUb250Paovfo8SIeWJ6BBW5kz08bNauzCV4wbB
	 7Zc7ADWvfPGWPf+oIgq756MXBnOu3JRpAm7hFld6oYxSlSaQs7n4o1XMQU85oHuuAF
	 xdGmPy5m7HQKg==
Date: Tue, 08 Dec 2026 05:16:40 +0000
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
From: Paul Moses <p@1g4.org>
Cc: bpf@vger.kernel.org, netdev@vger.kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, edumazet@kernel.org, ncardwell@google.com
Subject: Re: [PATCH bpf 3/3] bpf: Validate TCP option lengths in bpf_tcp_ops_store_hdr_opt()
Message-ID: <ozVItSqN_3mervfTv1T5UCcxhKaOkFNAJZaXW1su8GC-8dmENaIMIBKeaD0V7HRCLILOnEgjnRq_8ed5J2yXt3qzIx-rf_i2Rh5wohlU-Hc=@1g4.org>
In-Reply-To: <DNF261KV95UT.1JQRX4DOQOFAX@gmail.com>
References: <20261208035253.665405-1-p@1g4.org> <20261208035253.665405-4-p@1g4.org> <DNF261KV95UT.1JQRX4DOQOFAX@gmail.com>
Feedback-ID: 8253658:user:proton
X-Pm-Message-ID: 0d541932c773cbcc5b26b989b0590b0a94491f40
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





On Monday, December 7th, 2026 at 10:15 PM, Alexei Starovoitov <alexei.staro=
voitov@gmail.com> wrote:

> On Mon, Dec 07, 2026 at 07:53 PM Paul Moses <p@1g4.org> wrote:
> > +static int bpf_tcp_ops_append_off(const u8 *hdr, u32 off, u32 end)
> > +{
> > +=09if (off > end)
> > +=09=09return -EFAULT;
>=20
> Patches 1 and 2 are not necessary. Don't trust your LLM so blindly.
>=20
> instead of all 3:
>=20
> diff --git a/net/ipv4/bpf_tcp_ops.c b/net/ipv4/bpf_tcp_ops.c
> index 432ca07..78f7171 100644
> --- a/net/ipv4/bpf_tcp_ops.c
> +++ b/net/ipv4/bpf_tcp_ops.c
> @@ -120,7 +120,8 @@ BPF_CALL_4(bpf_tcp_ops_store_hdr_opt, void *, ctx, co=
nst void *, from,
>  =09op =3D skb->data + opt_off;
>  =09opend =3D skb->data + tcp_hdrlen(skb);
>  =09while (op < opend && *op !=3D TCPOPT_NOP) {
> -=09=09if (*op =3D=3D TCPOPT_EOL || op + 1 >=3D opend || op[1] < 2)
> +=09=09if (*op =3D=3D TCPOPT_EOL || op + 1 >=3D opend || op[1] < 2 ||
> +=09=09    op[1] > opend - op)
>  =09=09=09break;
>  =09=09op +=3D op[1];
>  =09}
>=20
> pw-bot: cr
>=20

The repro used both the forged length and the unbounded walk, so=20
I closed what was actually used. Stable is still untested. I was
trying to get rid of all these double fetch bugs. If you have a=20
easy one for this one too?

Unable to handle kernel NULL pointer dereference at virtual address 0000000=
000000000
Mem abort info:
  ESR =3D 0x0000000096000006
  EC =3D 0x25: DABT (current EL), IL =3D 32 bits
  SET =3D 0, FnV =3D 0
  EA =3D 0, S1PTW =3D 0
  FSC =3D 0x06: level 2 translation fault
Data abort info:
  ISV =3D 0, ISS =3D 0x00000006, ISS2 =3D 0x00000000
  CM =3D 0, WnR =3D 0, TnD =3D 0, TagAccess =3D 0
  GCS =3D 0, Overlay =3D 0, DirtyBit =3D 0
user pgtable: 4k pages, 48-bit VAs, pgdp=3D0000000042698000
[0000000000000000] pgd=3D0800000043551403, p4d=3D0800000043551403, pud=3D08=
0000004354b403, pmd=3D0000000000000000
Internal error: Oops: 0000000096000006 [#1]  SMP
Modules linked in:
CPU: 0 UID: 0 PID: 51 Comm: bpf_bprintf Not tainted 7.4.0-rc5+ #14 PREEMPT=
=20
Hardware name: linux,dummy-virt (DT)
pstate: 80400005 (Nzcv daif +PAN -UAO -TCO -DIT -SSBS BTYPE=3D--)
pc : __pi_strlen+0x14/0x150
lr : bstr_printf+0x10c/0x3f8
sp : ffff800080003990
x29: ffff8000800039a0 x28: ffffc2bbb4849615 x27: 0000000000000020
x26: ffff8000800ce000 x25: ffff8000800ce002 x24: ffff0000bf9ab134
x23: ffff8000800d5000 x22: 0000000000000405 x21: 0000000000000000
x20: ffff0000bf9ab534 x19: ffff0000bf9ab134 x18: 0000000100000001
x17: 0000840000000404 x16: 0000000120021001 x15: ffffc2bbb4a4f0a9
x14: 0000000000000008 x13: 0000000000000004 x12: 0000000000000000
x11: 0000000000000000 x10: 0000000000000005 x9 : 0000000000000000
x8 : 0101010101010101 x7 : 0000000000000000 x6 : ffffc2bbb458958c
x5 : 0000000000000000 x4 : 0000000000000000 x3 : 0000000000000000
x2 : ffff800080003998 x1 : 0000000000000405 x0 : 0000000000000000
Call trace:
 __pi_strlen+0x14/0x150 (P)
 bpf_trace_vprintk+0x84/0x1a8
 bpf_prog_486d5de60245a025_bpf_bprintf_probe+0x88/0xb0
 sk_filter_trim_cap+0x158/0x390
 udp_queue_rcv_one_skb+0xb8/0x448
 udp_queue_rcv_skb+0x114/0x158
 udp_unicast_rcv_skb+0x84/0x98
 udp_rcv+0x3e0/0x508
 ip_protocol_deliver_rcu+0x4c/0x130
 ip_local_deliver_finish+0xd4/0x150
 ip_local_deliver+0x6c/0x120
 ip_rcv_finish+0x6c/0x88
 ip_rcv+0x3c/0xf0
 __netif_receive_skb_one_core+0x4c/0x68
 __netif_receive_skb+0x20/0x68
 process_backlog+0x154/0x450
 __napi_poll+0x44/0x250
 net_rx_action+0x138/0x2c8
 handle_softirqs+0x140/0x468
 __do_softirq+0x18/0x20
 ____do_softirq+0x14/0x28
 call_on_irq_stack+0x30/0x58
 do_softirq_own_stack+0x20/0x30
 do_softirq+0x48/0x60
 __local_bh_enable_ip+0x88/0x98
 __dev_queue_xmit+0x578/0xb70
 ip_finish_output2+0x45c/0x4d8
 __ip_finish_output+0x68/0x140
 ip_finish_output+0x1c/0x118
 ip_output+0xa0/0x170
 ip_local_out+0x64/0x88
 ip_send_skb+0x24/0x90
 udp_send_skb+0x208/0x2d0
 udp_sendmsg+0x6c4/0x770
 inet_sendmsg+0x48/0x68
 __sock_sendmsg+0x48/0xc0
 __sys_sendto+0x108/0x160
 __arm64_sys_sendto+0x2c/0x40
 do_el0_svc+0x90/0xe0
 el0_svc+0x20/0x58
 el0t_64_sync_handler+0x40/0x100
 el0t_64_sync+0x154/0x158
Code: 92402c04 b200c3e8 f13fc09f 5400088c (a9400c02)=20
---[ end trace 0000000000000000 ]---





