Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701992;
	b=O+Bdl1hC0/2/dIKkPzbq8Cpwfao1v1gzTnX6EDp+08viydA+hRcliSDqLCslRZLK5CFE
	 Y3bjGI+FcG1dQRR6ZYm1/QTAwYoMCauRw1/rw9Pd49ajXgMU6eAnBzLgY1Kzvc79IikSZ
	 Sj4HUW2EM0golSZZR0OAtT7gCghvvWnUBiTsLJJlT3HsVEEPkjoZOHtnLreLT5xMnjsxy
	 B0s3ByF6xW2Q+SNgNENrh9I6Rt4SXeMwqTrIbRGqYtlFPwOZ21YoLZFBmZhh0X4OIwoNV
	 eHXYscLADS2jpXhGn1tJ29kF5U9dBmz56YbKmfdnFwlqxbNYNgfYSOKNWr6wOczL9+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701992;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OgrG3vyjIkGXE4cIswVPUdwurKwgNvzYcEzyIvr5hfY=;
	b=x/ebGNHgyDZONOOQt46f6qc7bBWzEKncXdgD/uw2/R5NRTlhwExVNm0+4nqmQbK2z2Zc
	 aqOq85Wo3V+CUrdbFPUVp9CimrP5sPMtIL+ZAKUg8j70PDDVWuLSv6GoR0szZ9GOR93wt
	 YpohJ1AsjKIOmcN6uZLXQD/dThB145++tEST9etOxXZGXhI4dvOyfWtAh7umgzh9gnIGj
	 JNDBzF4hj4vN67Ic2D/+jmNrwq8Dnd+Bhfbs+fhHDDb+JqUPcLnZ44HH4mUdkYsC7bUIL
	 7dfcp4y42sKszzGeQOByWqFOvrVbJSuRBGGpxffuvuZPDIJsCRYuUxFHc/acqUuibbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1g4.org;
	spf=pass smtp.mailfrom=1g4.org;
	dkim=pass header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=MDsXYPaL;
	arc=none smtp.remote-ip=79.135.106.116
Received: from mail-106116.protonmail.ch (mail-106116.protonmail.ch [79.135.106.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9502606A32D;
	Tue,  8 Dec 2026 03:53:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9502606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=1g4.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1g4.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=MDsXYPaL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1g4.org;
	s=protonmail; t=1796701988; x=1796961188;
	bh=OgrG3vyjIkGXE4cIswVPUdwurKwgNvzYcEzyIvr5hfY=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=MDsXYPaLdjWXZo44ltIeQml7UhgHK1SDdVPUs2BrPtMG5u9VXRvDJEAyzmHqXSwug
	 4HAdCpeocoba2jzFhSbAEYzJh7Z4+vmGpI5DOg4lgrcGgcDQ/MMlvfODNNhG23aDkK
	 8Rwu2UORjHASTWjFjXmGc4JfEtDnE1QkcEfHK1IARMb2LxALa4C0ViN1MxMOI9EEUN
	 1PzSm0QYeSaxVolGg9jj1VDS9ZyixT2CEHJvnVwvmLaPpNl+7orVfKkUEeoxGboomv
	 DqHJtq93C95EiK3JcvRStxlXYUbVAnyosu/JaowFGTnEj6EevCWyQjTe9n6Ac87ogu
	 e1uxcRgY5/1Rw==
Date: Tue, 08 Dec 2026 03:53:03 +0000
To: bpf@vger.kernel.org
From: Paul Moses <p@1g4.org>
Cc: netdev@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, edumazet@kernel.org, ncardwell@google.com, Paul Moses <p@1g4.org>
Subject: [PATCH bpf 0/3] bpf: fix TCP header option checks
Message-ID: <20261208035253.665405-1-p@1g4.org>
Feedback-ID: 8253658:user:proton
X-Pm-Message-ID: e20522bb8cea7695f0b61e52ba9295fd71dc5499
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

Patches 1 and 2 make bpf_store_hdr_opt() write the bytes it checked
and reject option lengths below two. Patch 3 stops the struct_ops
writer from walking past the end of the TCP header.

stable: CAP_BPF/CAP_NET_ADMIN
7.4: CAP_BPF/CAP_PERFMON

Unable to handle kernel paging request at virtual address 0000000012345008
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
user pgtable: 4k pages, 48-bit VAs, pgdp=3D00000000424b9000
[0000000012345008] pgd=3D08000000434f3403, p4d=3D08000000434f3403, pud=3D08=
00000043503403, pmd=3D0000000000000000
Internal error: Oops: 0000000096000006 [#1]  SMP
Modules linked in:
CPU: 0 UID: 0 PID: 51 Comm: bpf_marker Not tainted 7.4.0-rc5+ #14 PREEMPT=
=20
Hardware name: linux,dummy-virt (DT)
pstate: 80400005 (Nzcv daif +PAN -UAO -TCO -DIT -SSBS BTYPE=3D--)
pc : skb_segment+0x8e8/0xd80
lr : skb_segment+0x694/0xd80
sp : ffff800081a23490
x29: ffff800081a23520 x28: 0000000000000046 x27: 0000000000000046
x26: 0000000000000046 x25: ffff000002420600 x24: 0000052000004c69
x23: 0000000012345000 x22: 000000000001000d x21: 0000000000000000
x20: ffff000003340730 x19: ffff000003340cb0 x18: 0000000000023304
x17: 716d4f3369ce0a08 x16: 010100001eacec7f x15: 18902d11e80c82c2
x14: 31e67f8cccdc0100 x13: 0000000000000001 x12: 0000000000000140
x11: 0000000000000180 x10: ffff000003340b00 x9 : 0000000000000000
x8 : ffff000003340c80 x7 : 0045000800000000 x6 : 0000000000000000
x5 : ffff000003340c40 x4 : ffff0000033406c0 x3 : ffff800081a23348
x2 : 0000000000000820 x1 : ffff000001e25798 x0 : 0000000000000000
Call trace:
 skb_segment+0x8e8/0xd80 (P)
 tcp_gso_segment+0xf0/0x420
 tcp4_gso_segment+0x1c4/0x2c0
 inet_gso_segment+0x134/0x318
 skb_mac_gso_segment+0xcc/0x130
 __skb_gso_segment+0x104/0x158
 validate_xmit_skb+0x264/0x3a8
 __dev_queue_xmit+0x2c0/0xb70
 ip_finish_output2+0x45c/0x4d8
 __ip_finish_output+0x68/0x140
 ip_finish_output+0x1c/0x118
 ip_output+0xa0/0x170
 ip_local_out+0x64/0x88
 __ip_queue_xmit+0x490/0x508
 ip_queue_xmit+0x18/0x28
 __tcp_transmit_skb+0x8a0/0xb48
 tcp_write_xmit+0x788/0xe48
 __tcp_push_pending_frames+0x40/0xd0
 tcp_rcv_established+0x740/0x8f8
 tcp_v4_do_rcv+0xa4/0x458
 __release_sock+0x50/0xa0
 release_sock+0x9c/0xd8
 tcp_sendmsg+0x48/0x68
 inet_sendmsg+0x48/0x68
 __sock_sendmsg+0x48/0xc0
 __sys_sendto+0x108/0x160
 __arm64_sys_sendto+0x2c/0x40
 do_el0_svc+0x90/0xe0
 el0_svc+0x20/0x58
 el0t_64_sync_handler+0x40/0x100
 el0t_64_sync+0x154/0x158
Code: aa1503f4 b85ec3b5 2a170008 37000288 (f94006e8)=20

Paul Moses (3):
  bpf: Snapshot TCP header options before validation
  bpf: Reject TCP header options shorter than two bytes
  bpf: Validate TCP option lengths in bpf_tcp_ops_store_hdr_opt()

 net/core/filter.c      | 14 +++++++-----
 net/ipv4/bpf_tcp_ops.c | 51 ++++++++++++++++++++++++++----------------
 2 files changed, 40 insertions(+), 25 deletions(-)

--=20
2.56.0.lol.gf7de81456940

