Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419618;
	b=rrYd+NDrLeGndX/zFPCvTdKXQEt2rEy2vEAVV6dUHly9qm0YL3NzYeqrqvMZD72opvTL
	 Iq2FZvgmvl4s+VXgPgSetvUsdrWw7ocI6M09UgrUvbj9mNLw9ijY31cFvDtBmHp8OB4HT
	 8ZKLSU6h5oXafO5ChPdFKjGmi500x+VsrbTXkVFglc71+WcDNYnQf0FMdGtWkNmaDw3Mt
	 WSSE/1kZYCdnZeauLco1E3zCk076hmByEudsQBJJXkVaMpGsK5Cl45r1j3AKJM0K+dZqM
	 Gd0FKH6N2bXdqs7KYi/trf7BTZeq288HTyzHvIObM3qHhKvWLN25oU46zeDzsiB0o5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419618;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=/XaL/mFmdHtQ/j5DF931Q+Lceqd89i9cTvB5wQOCVKU=;
	b=WUePsKUyZEUZlbvo6Ab8SrWi4qp1toByhEM378vSBenGe0ijtx7wuYVha/bePKNJxms+
	 +kYntMYOlLmbw50v7PBpwDn86Z3pbaXVLE3nicdBquLkg0jEihcc0DxDGJFVUjtp2889I
	 buRCykfoQUKGyIzkd0t76YA8dtNQWEdMKZR07wKw8I6bogbjGgFkGWmo4k2yByqMdDv4v
	 dz8LOVWLQHeYAydOw65B21KTU1zUs8UKPkZVsb60QkZDbxkNgynbtKkW0Uf6nYvommXOA
	 jG+OOjCGuAj4u2MerMTkSR6+zOhjAfyUSoIjMoRDyTQcrfGJFPAqsb4ua0qqB+dctFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1g4.org;
	spf=pass smtp.mailfrom=1g4.org;
	dkim=pass header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=MlpmJ8P6;
	arc=none smtp.remote-ip=79.135.106.27
Received: from mail-10627.protonmail.ch (mail-10627.protonmail.ch [79.135.106.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB2AC606A32D;
	Fri,  4 Dec 2026 21:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB2AC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=1g4.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1g4.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=MlpmJ8P6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1g4.org;
	s=protonmail; t=1796419614; x=1796678814;
	bh=/XaL/mFmdHtQ/j5DF931Q+Lceqd89i9cTvB5wQOCVKU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=MlpmJ8P6LiN0uTVVnOy+Ha5t0swUgwykl++WIU0UGYyr6ttoJC+UmnxEW0XHOSItz
	 YbNiT+Q3/++pjJjhs4lgFYzwcZDH4Wvg36hEJmYwGXTTtiZKlv8WJ5nupG0DHz8Juq
	 HYFRP13yHOBx2DOuB8/buJuOwYlcK6ULp68crHccsn0WYZzq/EArJVWoK9y1tmteLF
	 Oth1hRCwnroGCBXxv04xaqvPOgPjMUSn/AUt9CxUpMX5OniTfSbp7LkMU9zJC4HPrk
	 kfRK9Vc+sX0KgIEs/ytSl4dEbRDreKAjL9EKzyaWiRUu41mHLtAt1rFp8El8JX/pg2
	 DPSWlUKFHgRvA==
Date: Fri, 04 Dec 2026 21:26:50 +0000
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
From: Paul Moses <p@1g4.org>
Cc: bpf@vger.kernel.org, netdev@vger.kernel.org, daniel@iogearbox.net, martin.lau@linux.dev, edumazet@kernel.org, ncardwell@google.com, kuniyu@google.com, jiayuan.chen@linux.dev
Subject: Re: [PATCH bpf v2 0/3] tcp, bpf: fix CA state on open and the TCP_CONGESTION name check
Message-ID: <0qI4bliEJoe1Gzuxoccq94xz28S015yDsjw2nfkjEAyABbd6OQ3d8MEGJ5WX6zuDQhbfOH2IxT36YERbqvYrlYwHeaRGXNsWeurXQahMGH0=@1g4.org>
In-Reply-To: <DNC9500T7CFW.33DZ9BCBYWA12@gmail.com>
References: <cover.1796374535.git.p@1g4.org> <DNC9500T7CFW.33DZ9BCBYWA12@gmail.com>
Feedback-ID: 8253658:user:proton
X-Pm-Message-ID: aa3cc7090c56aae00a069975502765f8962fae1b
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

> > Patch 2 needs Jiayuan's fix [2] so the clone hook runs after the
> > child's CA state is cleared.
>=20
> It doesn't.
> Without [2] the lsm prog can init a cc on the child before
> tcp_ca_openreq_child() runs.
> The reset drops that state without ->release().
> cdg is the only in-tree cc with ->release(), and bpf_setsockopt()
> refuses cdg. So there is nothing to free.
> A bpf cc gets ->init() twice. That's all.
> Patches 1 and 2 don't depend on [2]. The backports don't either.
>=20

Sorry, I should have been more clear why it's needed.

1. Listener selects ca_noswitch =E2=86=92 listener owns the only struct_ops=
 map reference.
2. Link and map fd are closed.
3. Child inherits icsk_ca_ops =3D ca_noswitch but takes no reference.
4. LSM hook switches child to cubic =E2=86=92 tcp_cleanup_congestion_contro=
l() drops the
   listener=E2=80=99s map reference.
5. Map is freed.
6. Listener close touches the dangling icsk_ca_ops

Run /init as init process
BPF_LSM_CGROUP attach ret=3D0 errno=3D22
listener ca_noswitch ret=3D0 errno=3D22
CA LINK/OBJ CLOSED
connect ret=3D0 errno=3D22
accept ret=3D5 errno=3D22
CHILD_CC=3Dcubic
sleep before listener close
listener closed=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
BUG: KASAN: slab-use-after-free in tcp_cleanup_congestion_control+0xcc/0x17=
0

Read of size 8 at addr ffff000005bcdbb0 by task lsm_mapreg/55

CPU: 0 UID: 0 PID: 55 Comm: lsm_mapreg Not tainted 7.4.0-rc5+ #13 PREEMPT=
=20
DONEHardware name: linux,dummy-virt (DT)
Call trace:

 show_stack+0x1c/0x30 (C)
 __dump_stack+0x24/0x30
 dump_stack_lvl+0x60/0x80
 print_report+0xd4/0x248
 kasan_report+0x88/0xc0
 __asan_report_load8_noabort+0x1c/0x28
 tcp_cleanup_congestion_control+0xcc/0x170
 tcp_v4_destroy_sock+0x14c/0x410
 inet_csk_destroy_sock+0x104/0x210
 __tcp_close+0x77c/0x9e0
 tcp_close+0x30/0xf8
 inet_release+0x114/0x180
 __sock_release+0x9c/0x1b8
 sock_close+0x1c/0x30
 __fput+0x140/0x3c0
 fput_close_sync+0x94/0x1c0
 __arm64_sys_close+0x7c/0xc8
 do_el0_svc+0x134/0x1e0
 el0_svc+0x40/0x100
 el0t_64_sync_handler+0x40/0x100
 el0t_64_sync+0x154/0x158

Allocated by task 55:
 kasan_save_track+0x3c/0x80
 kasan_save_alloc_info+0x3c/0x48
 __kasan_kmalloc+0x98/0xb0
 __kmalloc_node_noprof+0x2e8/0x5f0
 __bpf_map_area_alloc+0x80/0x188
 bpf_map_area_alloc+0x18/0x28
 bpf_struct_ops_map_alloc+0x1b8/0x580
 map_create+0x610/0xfe8
 __sys_bpf+0x190/0x538
 __arm64_sys_bpf+0xd0/0xf0
 do_el0_svc+0x134/0x1e0
 el0_svc+0x40/0x100
 el0t_64_sync_handler+0x40/0x100
 el0t_64_sync+0x154/0x158

Freed by task 41:
 kasan_save_track+0x3c/0x80
 kasan_save_free_info+0x50/0x68
 __kasan_slab_free+0x90/0xc0
 kfree+0x160/0x558
 kvfree+0x34/0x48
 bpf_map_area_free+0x14/0x28
 __bpf_struct_ops_map_free+0x158/0x1b0
 bpf_struct_ops_map_free+0x100/0x130
 bpf_map_free+0x170/0x3f8
 bpf_map_free_deferred+0x98/0xe0
 process_scheduled_works+0x794/0xf80
 worker_thread+0x660/0xa10
 kthread+0x2ac/0x3b0
 ret_from_fork+0x10/0x20

Last potentially related work creation:
 kasan_save_stack+0x3c/0x68
 __kasan_record_aux_stack+0xbc/0xd0
 kasan_record_aux_stack+0x10/0x18
 insert_work+0x40/0x150
 __queue_work+0x950/0xea0
 queue_work_on+0x90/0xc8
 bpf_map_free_in_work+0x100/0x120
 bpf_map_free_rcu_gp+0x18/0x28
 srcu_invoke_callbacks+0x22c/0x4d0
 process_scheduled_works+0x794/0xf80
 worker_thread+0x660/0xa10
 kthread+0x2ac/0x3b0
 ret_from_fork+0x10/0x20

The buggy address belongs to the object at ffff000005bcd800
 which belongs to the cache kmalloc-1k of size 1024
The buggy address is located 944 bytes inside of
 freed 1024-byte region [ffff000005bcd800, ffff000005bcdc00)

The buggy address belongs to the physical page:
page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x45bc8
head: order:3 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount:0
flags: 0x40(head|zone=3D0)
page_type: f5(slab)
raw: 0000000000000040 ffff0000048030c0 fffffdffc0315e10 fffffdffc0345010
raw: 0000000000000000 00000000000a000a 00000000f5000000 0000000000000000
head: 0000000000000040 ffff0000048030c0 fffffdffc0315e10 fffffdffc0345010
head: 0000000000000000 00000000000a000a 00000000f5000000 0000000000000000
head: 0000000000000003 fffffdffc016f201 00000000ffffffff 00000000ffffffff
head: 0000000000000000 0000000000000000 00000000ffffffff 0000000000000008
page dumped because: kasan: bad access detected

Memory state around the buggy address:
 ffff000005bcda80: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
 ffff000005bcdb00: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
>ffff000005bcdb80: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
                                     ^
 ffff000005bcdc00: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
 ffff000005bcdc80: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
Disabling lock debugging due to kernel taint
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
BUG: KASAN: slab-use-after-free in bpf_map_put+0x2c/0x1a0
Write of size 8 at addr ffff000005bcd918 by task lsm_mapreg/55

CPU: 0 UID: 0 PID: 55 Comm: lsm_mapreg Tainted: G    B               7.4.0-=
rc5+ #13 PREEMPT=20
Tainted: [B]=3DBAD_PAGE
Hardware name: linux,dummy-virt (DT)
Call trace:
 show_stack+0x1c/0x30 (C)
 __dump_stack+0x24/0x30
 dump_stack_lvl+0x60/0x80
 print_report+0xd4/0x248
 kasan_report+0x88/0xc0
 kasan_check_range+0x174/0x1a8
 __kasan_check_write+0x1c/0x28
 bpf_map_put+0x2c/0x1a0
 bpf_struct_ops_put+0x18/0x28
 tcp_cleanup_congestion_control+0x108/0x170
 tcp_v4_destroy_sock+0x14c/0x410
 inet_csk_destroy_sock+0x104/0x210
 __tcp_close+0x77c/0x9e0
 tcp_close+0x30/0xf8
 inet_release+0x114/0x180
 __sock_release+0x9c/0x1b8
 sock_close+0x1c/0x30
 __fput+0x140/0x3c0
 fput_close_sync+0x94/0x1c0
 __arm64_sys_close+0x7c/0xc8
 do_el0_svc+0x134/0x1e0
 el0_svc+0x40/0x100
 el0t_64_sync_handler+0x40/0x100
 el0t_64_sync+0x154/0x158

Allocated by task 55:
 kasan_save_track+0x3c/0x80
 kasan_save_alloc_info+0x3c/0x48
 __kasan_kmalloc+0x98/0xb0
 __kmalloc_node_noprof+0x2e8/0x5f0
 __bpf_map_area_alloc+0x80/0x188
 bpf_map_area_alloc+0x18/0x28
 bpf_struct_ops_map_alloc+0x1b8/0x580
 map_create+0x610/0xfe8
 __sys_bpf+0x190/0x538
 __arm64_sys_bpf+0xd0/0xf0
 do_el0_svc+0x134/0x1e0
 el0_svc+0x40/0x100
 el0t_64_sync_handler+0x40/0x100
 el0t_64_sync+0x154/0x158

Freed by task 41:
 kasan_save_track+0x3c/0x80
 kasan_save_free_info+0x50/0x68
 __kasan_slab_free+0x90/0xc0
 kfree+0x160/0x558
 kvfree+0x34/0x48
 bpf_map_area_free+0x14/0x28
 __bpf_struct_ops_map_free+0x158/0x1b0
 bpf_struct_ops_map_free+0x100/0x130
 bpf_map_free+0x170/0x3f8
 bpf_map_free_deferred+0x98/0xe0
 process_scheduled_works+0x794/0xf80
 worker_thread+0x660/0xa10
 kthread+0x2ac/0x3b0
 ret_from_fork+0x10/0x20

Last potentially related work creation:
 kasan_save_stack+0x3c/0x68
 __kasan_record_aux_stack+0xbc/0xd0
 kasan_record_aux_stack+0x10/0x18
 insert_work+0x40/0x150
 __queue_work+0x950/0xea0
 queue_work_on+0x90/0xc8
 bpf_map_free_in_work+0x100/0x120
 bpf_map_free_rcu_gp+0x18/0x28
 srcu_invoke_callbacks+0x22c/0x4d0
 process_scheduled_works+0x794/0xf80
 worker_thread+0x660/0xa10
 kthread+0x2ac/0x3b0
 ret_from_fork+0x10/0x20

The buggy address belongs to the object at ffff000005bcd800
 which belongs to the cache kmalloc-1k of size 1024
The buggy address is located 280 bytes inside of
 freed 1024-byte region [ffff000005bcd800, ffff000005bcdc00)

The buggy address belongs to the physical page:
page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x45bc8
head: order:3 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount:0
flags: 0x40(head|zone=3D0)
page_type: f5(slab)
raw: 0000000000000040 ffff0000048030c0 fffffdffc0315e10 fffffdffc0345010
raw: 0000000000000000 00000000000a000a 00000000f5000000 0000000000000000
head: 0000000000000040 ffff0000048030c0 fffffdffc0315e10 fffffdffc0345010
head: 0000000000000000 00000000000a000a 00000000f5000000 0000000000000000
head: 0000000000000003 fffffdffc016f201 00000000ffffffff 00000000ffffffff
head: 0000000000000000 0000000000000000 00000000ffffffff 0000000000000008
page dumped because: kasan: bad access detected

Memory state around the buggy address:
 ffff000005bcd800: fa fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
 ffff000005bcd880: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
>ffff000005bcd900: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
                            ^
 ffff000005bcd980: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
 ffff000005bcda00: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
LSM_MAPREG_EXIT=3D0
 dump_stack_lvl+0x60/0x80
 print_report+0xd4/0x248
 kasan_report+0x88/0xc0
 __asan_report_load8_noabort+0x1c/0x28
 tcp_cleanup_congestion_control+0xcc/0x170
 tcp_v4_destroy_sock+0x14c/0x410
 inet_csk_destroy_sock+0x104/0x210
 __tcp_close+0x77c/0x9e0
 tcp_close+0x30/0xf8
 inet_release+0x114/0x180
 __sock_release+0x9c/0x1b8
 sock_close+0x1c/0x30
 __fput+0x140/0x3c0
 fput_close_sync+0x94/0x1c0
 __arm64_sys_close+0x7c/0xc8
 do_el0_svc+0x134/0x1e0
 el0_svc+0x40/0x100
 el0t_64_sync_handler+0x40/0x100
 el0t_64_sync+0x154/0x158

Allocated by task 55:
 kasan_save_track+0x3c/0x80
 kasan_save_alloc_info+0x3c/0x48
 __kasan_kmalloc+0x98/0xb0
 __kmalloc_node_noprof+0x2e8/0x5f0
 __bpf_map_area_alloc+0x80/0x188
 bpf_map_area_alloc+0x18/0x28
 bpf_struct_ops_map_alloc+0x1b8/0x580
 map_create+0x610/0xfe8
 __sys_bpf+0x190/0x538
 __arm64_sys_bpf+0xd0/0xf0
 do_el0_svc+0x134/0x1e0
 el0_svc+0x40/0x100
 el0t_64_sync_handler+0x40/0x100
 el0t_64_sync+0x154/0x158

Freed by task 41:
 kasan_save_track+0x3c/0x80
 kasan_save_free_info+0x50/0x68
 __kasan_slab_free+0x90/0xc0
 kfree+0x160/0x558
 kvfree+0x34/0x48
 bpf_map_area_free+0x14/0x28
 __bpf_struct_ops_map_free+0x158/0x1b0
 bpf_struct_ops_map_free+0x100/0x130
 bpf_map_free+0x170/0x3f8
 bpf_map_free_deferred+0x98/0xe0
 process_scheduled_works+0x794/0xf80
 worker_thread+0x660/0xa10
 kthread+0x2ac/0x3b0
 ret_from_fork+0x10/0x20

Last potentially related work creation:
 kasan_save_stack+0x3c/0x68
 __kasan_record_aux_stack+0xbc/0xd0
 kasan_record_aux_stack+0x10/0x18
 insert_work+0x40/0x150
 __queue_work+0x950/0xea0
 queue_work_on+0x90/0xc8
 bpf_map_free_in_work+0x100/0x120
 bpf_map_free_rcu_gp+0x18/0x28
 srcu_invoke_callbacks+0x22c/0x4d0
 process_scheduled_works+0x794/0xf80
 worker_thread+0x660/0xa10
 kthread+0x2ac/0x3b0
 ret_from_fork+0x10/0x20

The buggy address belongs to the object at ffff000005bcd800
 which belongs to the cache kmalloc-1k of size 1024
The buggy address is located 944 bytes inside of
 freed 1024-byte region [ffff000005bcd800, ffff000005bcdc00)

The buggy address belongs to the physical page:
page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x45bc8
head: order:3 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount:0
flags: 0x40(head|zone=3D0)
page_type: f5(slab)
raw: 0000000000000040 ffff0000048030c0 fffffdffc0315e10 fffffdffc0345010
raw: 0000000000000000 00000000000a000a 00000000f5000000 0000000000000000
head: 0000000000000040 ffff0000048030c0 fffffdffc0315e10 fffffdffc0345010
head: 0000000000000000 00000000000a000a 00000000f5000000 0000000000000000
head: 0000000000000003 fffffdffc016f201 00000000ffffffff 00000000ffffffff
head: 0000000000000000 0000000000000000 00000000ffffffff 0000000000000008
page dumped because: kasan: bad access detected

Memory state around the buggy address:
 ffff000005bcda80: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
 ffff000005bcdb00: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
>ffff000005bcdb80: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
                                     ^
 ffff000005bcdc00: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
 ffff000005bcdc80: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
Disabling lock debugging due to kernel taint
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
BUG: KASAN: slab-use-after-free in bpf_map_put+0x2c/0x1a0
Write of size 8 at addr ffff000005bcd918 by task lsm_mapreg/55

CPU: 0 UID: 0 PID: 55 Comm: lsm_mapreg Tainted: G    B               7.4.0-=
rc5+ #13 PREEMPT=20
Tainted: [B]=3DBAD_PAGE
Hardware name: linux,dummy-virt (DT)
Call trace:
 show_stack+0x1c/0x30 (C)
 __dump_stack+0x24/0x30
 dump_stack_lvl+0x60/0x80
 print_report+0xd4/0x248
 kasan_report+0x88/0xc0
 kasan_check_range+0x174/0x1a8
 __kasan_check_write+0x1c/0x28
 bpf_map_put+0x2c/0x1a0
 bpf_struct_ops_put+0x18/0x28
 tcp_cleanup_congestion_control+0x108/0x170
 tcp_v4_destroy_sock+0x14c/0x410
 inet_csk_destroy_sock+0x104/0x210
 __tcp_close+0x77c/0x9e0
 tcp_close+0x30/0xf8
 inet_release+0x114/0x180
 __sock_release+0x9c/0x1b8
 sock_close+0x1c/0x30
 __fput+0x140/0x3c0
 fput_close_sync+0x94/0x1c0
 __arm64_sys_close+0x7c/0xc8
 do_el0_svc+0x134/0x1e0
 el0_svc+0x40/0x100
 el0t_64_sync_handler+0x40/0x100
 el0t_64_sync+0x154/0x158

Allocated by task 55:
 kasan_save_track+0x3c/0x80
 kasan_save_alloc_info+0x3c/0x48
 __kasan_kmalloc+0x98/0xb0
 __kmalloc_node_noprof+0x2e8/0x5f0
 __bpf_map_area_alloc+0x80/0x188
 bpf_map_area_alloc+0x18/0x28
 bpf_struct_ops_map_alloc+0x1b8/0x580
 map_create+0x610/0xfe8
 __sys_bpf+0x190/0x538
 __arm64_sys_bpf+0xd0/0xf0
 do_el0_svc+0x134/0x1e0
 el0_svc+0x40/0x100
 el0t_64_sync_handler+0x40/0x100
 el0t_64_sync+0x154/0x158

Freed by task 41:
 kasan_save_track+0x3c/0x80
 kasan_save_free_info+0x50/0x68
 __kasan_slab_free+0x90/0xc0
 kfree+0x160/0x558
 kvfree+0x34/0x48
 bpf_map_area_free+0x14/0x28
 __bpf_struct_ops_map_free+0x158/0x1b0
 bpf_struct_ops_map_free+0x100/0x130
 bpf_map_free+0x170/0x3f8
 bpf_map_free_deferred+0x98/0xe0
 process_scheduled_works+0x794/0xf80
 worker_thread+0x660/0xa10
 kthread+0x2ac/0x3b0
 ret_from_fork+0x10/0x20

Last potentially related work creation:
 kasan_save_stack+0x3c/0x68
 __kasan_record_aux_stack+0xbc/0xd0
 kasan_record_aux_stack+0x10/0x18
 insert_work+0x40/0x150
 __queue_work+0x950/0xea0
 queue_work_on+0x90/0xc8
 bpf_map_free_in_work+0x100/0x120
 bpf_map_free_rcu_gp+0x18/0x28
 srcu_invoke_callbacks+0x22c/0x4d0
 process_scheduled_works+0x794/0xf80
 worker_thread+0x660/0xa10
 kthread+0x2ac/0x3b0
 ret_from_fork+0x10/0x20

