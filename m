Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796446242;
	b=TPYgWDyFxX+t1cp2WJNJ95zd0QaPm71PksGmX5sj9jXaTO7R9zilJONKf+TCv2F1X5bV
	 F64n2TpwV5NSkIlMx7xil9Pkef3wGTB1AdxwIvloltzXyqKJ077GtLudWyFi5iPfaBpug
	 1M5s+kGENbCe6L7bcHQLW2zFi1gZMBBYuGD5+VzoYIwKgsLpDhJge5LU+yDdE3y/9kUzj
	 By6g56eEeA0Jy0my1v+F54b4YiqrVMUSWOqHd+hpapaRkNB+IE5cYKaAvOiwB1WSniRKM
	 GNj4MF75Tn8PVynm9xeVTZA1iIdZECBP7mGUeA2ZzmtrQ/K+u4eB8O00S62CaSYXgTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796446242;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=ms4nCqPnqTFaB5X7o79Gc8v1Qx+Mo/qQdbOEaChxBSk=;
	b=mpQhMgwhBp12cSO03Oq+4jg/2pLunk8SnRGDOIBf5Ok5lK7JeZKVe9gYCDQDJvCxIEEr
	 RWF42PzGKgsvZT9C8WxBpHBSCYjdCul3Xzuo0JHi6FXbyR1QzrAZaAfW42n8J5HoFEJfe
	 BhmkPfT7wm7DX1r2u1K8ubU4TWMdaWHY2gW3QyP6OWOzUW/+DCah/QNeuWsWj5eNwkD8N
	 al42WTvRHChBLn9Jp4lVR2tQo2siLo8bOGGbS0JeoiFvuJI0qbFjZ9GsW4AdAvSJTvjI5
	 fnYv2BwRR0tp9I1IiFVTxYhgOdxpv2R3d0ajuPm+1BXxFn7IPdPRN3iCVWHbYywf2Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1g4.org;
	spf=pass smtp.mailfrom=1g4.org;
	dkim=pass header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=ophGiETv;
	arc=none smtp.remote-ip=185.70.43.97
Received: from mail-4397.protonmail.ch (mail-4397.protonmail.ch [185.70.43.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6245B606A32D
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 04:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6245B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=1g4.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1g4.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=ophGiETv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1g4.org;
	s=protonmail; t=1796446239; x=1796705439;
	bh=ms4nCqPnqTFaB5X7o79Gc8v1Qx+Mo/qQdbOEaChxBSk=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=ophGiETv2KXjLokB5za8cV9J2vMu9lNwMAtL+lss2L5HcoZmxht/EbJGU8jHnFD0e
	 +xXFhVVxsWZ0jPj+0+J/C0CyqR5EcFQmr//YeBvXFRwlOXoScCpg318YKV49rBR1bt
	 Pn5JsIRLNuy0hXxTaiv3cjDHXWsBZgLkzEA+5dHDrfgLHgfm5JIFbEn1Lf0O0X5l1C
	 Xr35GgF7c004M6VqHRgOdmalUvlb0GmviWzpGVOMVkWWh9DgTwl/4flxbVz294a6oR
	 zKD0+kYQ/H4nco+cl3DWf2sn1c9p32vlxONEHS6gVvFLczfvNyn6X+iePE/pYhF8ac
	 BJIcJk1t0YzsA==
Date: Sat, 05 Dec 2026 04:50:34 +0000
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
From: Paul Moses <p@1g4.org>
Cc: bpf@vger.kernel.org, netdev@vger.kernel.org, daniel@iogearbox.net, martin.lau@linux.dev, edumazet@kernel.org, ncardwell@google.com, kuniyu@google.com, jiayuan.chen@linux.dev
Subject: Re: [PATCH bpf v2 0/3] tcp, bpf: fix CA state on open and the TCP_CONGESTION name check
Message-ID: <2otRMj-pH-vkYkLYIT6dpXg8UAuU1t2qabqsrXWCNC70Ql4DRMtxzPZXfKbcNvHXSHRuP-oRVyQqflfD9K_55OnWL1ORrbQAdQYyBNqYo1c=@1g4.org>
In-Reply-To: <DNCG6W97X6S5.20HJGVQ84C2FW@gmail.com>
References: <cover.1796374535.git.p@1g4.org> <DNC9500T7CFW.33DZ9BCBYWA12@gmail.com> <0qI4bliEJoe1Gzuxoccq94xz28S015yDsjw2nfkjEAyABbd6OQ3d8MEGJ5WX6zuDQhbfOH2IxT36YERbqvYrlYwHeaRGXNsWeurXQahMGH0=@1g4.org> <DNCEWOBJTPJF.3VGK5DRAMAV1N@gmail.com> <t7fsk0hbV-A2qnzjQnX34xQbAvJd3Yj8p5kbhA0zOCrIdWSfCSYkkVn-qQWagoYh8yDYUYvi7yvXHkkS7Cg0hdxW3phTyboXYEK1jo-W384=@1g4.org> <DNCG6W97X6S5.20HJGVQ84C2FW@gmail.com>
Feedback-ID: 8253658:user:proton
X-Pm-Message-ID: faaefdf988cb66d9654ed32640557b40ca51b110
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

On Friday, December 4th, 2026 at 8:36 PM, Alexei Starovoitov <alexei.starov=
oitov@gmail.com> wrote:

> On Fri, Dec 04, 2026 at 06:22 PM Paul Moses <p@1g4.org> wrote:
> > Yes, the refcount bug is independent. My concern is that patch 2 clears=
 CA state
> > already initialized by the hook.
> >
> >     unpatched (#14):          init=3D1 release=3D1
> >     all patches without [2]:  init=3D2 release=3D1
> >     all patches with [2]:     init=3D1 release=3D1
> >
> > Without [2], the child's CA is initialized twice without a release in b=
etween.
>=20
> Yes. ->init() runs twice. It's harmless.
> The second ->init() starts from zeroed icsk_ca_priv, like the first one.
> Rows 1 and 2 have a real bug. They leak a reference on ca_count.
> The lsm prog takes one. tcp_ca_openreq_child() takes one more, because
> icsk_ca_setsockopt =3D=3D 1. close() puts one.
> So this prog needs [2] with and without patch 2.
>=20
> > I can move the reset before the hook instead and drop the backport prer=
eq note,
> > but I feel like we're making this more complicated than it needs to be.
>=20
> Pls don't move it. Without [2] the moved reset misses this case:
>=20
>   inet_csk_clone_lock()
>     reset
>     lsm prog: bpf_setsockopt("vegas")   tcp_vegas_init()
>                                         icsk_ca_initialized =3D 1
>   tcp_ca_openreq_child()                route has "congctl cdg"
>                                         icsk_ca_ops =3D cdg
>   tcp_init_transfer()                   skips tcp_cdg_init()
>=20
> cdg sees ca->gradients =3D=3D 0x7fffffff7fffffff again.
> The reset in tcp_ca_openreq_child() covers it with and without [2].
>=20
> Keep patch 2 as-is. Drop the note only.
>=20

This is same highspeed splat on a different path than before which maybe=20
makes it more clear. I admit this is still rather benign and may not change
your mind, but worth sharing that it's effects are not 0.

1. The LSM hook selects nv and runs tcpnv_init() with bpf_chg_cc_inprogress=
=20
   set. The nested CA change returns -EBUSY.
2. Patch 2 clears icsk_ca_initialized in tcp_ca_openreq_child().
3. tcp_init_transfer() calls tcpnv_init() again, this time without the guar=
d=20
   set.
4. The nested CA change succeeds, but tcpnv_init() continues writing to=20
   icsk_ca_priv after the CA has been replaced, corrupting the new CA's sta=
te.

    Run /init as init process
    NV_BEGIN
    insmod=3D0
    reno bbr bic cubic dctcp westwood highspeed htcp nv
    LSM attach=3D0 errno=3D22
    SOCKOPS attach=3D0 errno=3D22
    accept=3D11 errno=3D22
    CHILD_CC=3Dhighspeed
    Unable to handle kernel paging request at virtual address ffff7001102f4=
31f
    KASAN: probably wild-memory-access in range [0xffff8008817a18f8-0xffff8=
008817a18ff]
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
    [ffff7001102f431f] pgd=3D0000000000000000, p4d=3D00000000ff7ee003, pud=
=3D0000000000000000
    Internal error: Oops: 0000000096000005 [#1]  SMP
    Modules linked in: tcp_nv
    CPU: 0 UID: 0 PID: 56 Comm: nvclone Not tainted 7.4.0-rc5+ #13 PREEMPT=
=20
    Hardware name: linux,dummy-virt (DT)
    pstate: 60400005 (nZCv daif +PAN -UAO -TCO -DIT -SSBS BTYPE=3D--)
    pc : hstcp_cong_avoid+0xec/0x898
    lr : tcp_ack+0x2b3c/0x4568
    sp : ffff8000847b7720
    x29: ffff8000847b7770 x28: 1ffff000108f6f21 x27: ffff8000847b7908
    x26: 1fffe00001799462 x25: ffff00000bcca310 x24: ffff8000847b78f0
    x23: ffff00000bcc9b40 x22: 0000000000055506 x21: 0000000000000001
    x20: ffff8000821dc580 x19: 0000000000000003 x18: ffff800024cfa000
    x17: 1ffff001102f431f x16: 00000000fffb77c3 x15: ffff8000819e5ae0
    x14: 1fffe0000179946d x13: ffff00000bcca368 x12: 0000000000000002
    x11: 1fffe0000179947f x10: ffff00000bcca3fc x9 : dfff800000000000
    x8 : ffff8008817a18f8 x7 : 0000000000000000 x6 : 0000000000000000
    x5 : 0000000000000001 x4 : 0000000000000000 x3 : 0000000000055506
    x2 : 0000000000000001 x1 : 000000006efcd038 x0 : ffff00000bcc9b40
    Call trace:
     hstcp_cong_avoid+0xec/0x898 (P)
     tcp_ack+0x2b3c/0x4568
     tcp_rcv_established+0x508/0x2250
     tcp_v4_do_rcv+0x198/0xab0
     __release_sock+0xd0/0x1b0
     release_sock+0x12c/0x1b8
     tcp_sendmsg+0x48/0x68
     inet_sendmsg+0x9c/0xc0
     __sock_sendmsg+0xb4/0x148
     __sys_sendto+0x194/0x208
     __arm64_sys_sendto+0xec/0x110
     do_el0_svc+0x134/0x1e0
     el0_svc+0x40/0x100
     el0t_64_sync_handler+0x40/0x100
     el0t_64_sync+0x154/0x158
    Code: 9000252f 912b81ef 8b100de8 d343fd11 (38e96a31)=20

This does not happen on unpatched or with [2] applied.

What about oot modules? bpf is incredibly intricate and I'd imagine is forc=
ed=20
to be less considerate, but it's less the case for net.

More historical context:
https://github.com/torvalds/linux/commit/8919a9b31eb4fb4c0a93e5fb350a626924=
302aa6
https://github.com/torvalds/linux/commit/be5d1b61a2ad28c7e57fe8bfa277373e8e=
cffcdc


