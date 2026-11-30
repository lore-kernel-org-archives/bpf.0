Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051587;
	b=1sg5CDPFGvE/8gOUU/u+yTO3KvHbzqHjCswqEm8M226XjVt42lAH5HBl5nJKEsnuGixf
	 /lZPvLjMy3EUSejb7Ke4nMQA0uT01zTItbFMN3chQoypSi2q3rScbaZv8p/iSWOgSapoZ
	 esT78YDKTfs7eEbMuWe5FFy1H82euUzHqUIFLty7g7Nv32YA2xl5OGoQUu2D5bxYS800l
	 1Zn9KdqTDFJUSu2R/xeoO7FnNEnejWmqOy4ugFizlVFwjUXjcZs2XZA2Pp1LaQky8oCIa
	 qj9Bxym5iKgNqmTdLURflriYY5zcf1vamA+QTRRxoVZkz2qtHk7rKC9ICVbm93Jil8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=55+oQhz4nCNrnLlABzf6T539hw+8Zcw007LXyCrPEao=;
	b=JVY5jr4karpeevsSasoJiiaR8MJIYBWs6LWpEiVUFmgndtxLrTh/n3VmyhzJpHrWtoVz
	 KWcC3L7fQG/guWn6E+cDLZK0UGcrzUDM79vcCFLp70AWPKx5w2n/55lytbymGy0CTAcWn
	 L1mm8W9VWYab6TllmllZLVZDe21WeEskeS9gxIJ4OTM/HCpjLnaXN63KWDhHJEcas2EkJ
	 BAn7VNyNHWwl5Lwu6hnfesMv53MwuFGPmOvBq2PbMzb09CWIHCEiXh7KKT+9C5iPLQQ85
	 rCGm92oXlKA2OG7c/RB78QNI67NSutde33qqgTE9bNDIRyOyDS99zY5kDcnfVTEiL6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tpqe0Myn;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22C30606A325
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 15:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22C30606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tpqe0Myn
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so6554794f8f.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 07:13:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796051585; x=1796656385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=55+oQhz4nCNrnLlABzf6T539hw+8Zcw007LXyCrPEao=;
        b=tpqe0MynJ0PclqscD3oHZE7sQKm6cRQ1OK3FNdfoB5dwsIqNQec14mcq8CTd624drW
         Ab/FlurkOt1xFCzmgJSAF03lMv19homHwy7nhYFEkW1y0coX2z39iAKZmheBPW1QfNsk
         ktQ4cQhIZ9nvAZAhCSVyO3j3kk6MIwvphbPvzPzGbGpvZxGoLA/qkHPimbrgrjWCTVeI
         /xJqKd2gsd70GbENPfic+qYRe9OXKbGco40/0nUk0ajc769kZKGA75EA8AnUCWwJ1tZX
         6Y+d2QkN8Qolj1p6MtoUNeo8c+nfbJcR7jvXqQ7UIpUqDwwikuLgpb57HD9Gho6xdA3Z
         3LvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796051585; x=1796656385;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=55+oQhz4nCNrnLlABzf6T539hw+8Zcw007LXyCrPEao=;
        b=bbYeU/pxRo9Vya/b4X2o49+rRh9qzFopU2wLpZqZZVms0TNkTYYoc67UZqEWSm7P0X
         xK8AnUaSOvgBrYe05sBj+bXCvGk38cAZoR9/25oO0jKGdmXwuGRhhuHckpvsY86pqX7D
         o4y+NkDg1gByv/tBnH3o2ebfrW5v7tqIoI2olWSD2tI7VMh/d/t/xHljT0sCTRVgnYVV
         9ISdBWI+IXoG6HvU0ENXjxXeyQpUwf3XDkdaUylxfwDMnfAT19dksQqsv27M12p2mgFj
         lvAcCkYYbKgtVkREXezzRztBQ5Kyp6B/hkbNXVhKf3V/ySXPZzN4wwA+tYxo7EcSZOiF
         pv7A==
X-Gm-Message-State: APuU4Z+wCib0idnI0WHmowKNNeXMXwNNu4Q9ZNPQ8HwZr15k6/ABe9Ls
	MCbcOgxsSq2MHiBhDP2Mqwx92kf8lair9PVfwF8/zhHcorBdUmUCMxgLIg0UvXYD
X-Gm-Gg: AZFdTZfQL/T76WpU8uLEQInDXTHamrPqbcAsaSjUbtmNYvJFeI2G2t259Cu7qbpSumE
	PP+CWaZr9y3ZME5bI80no2szkc4nd5TykC/nppJfUtgaGNrzGiimI+/A7DzlvVxT/Jj2RgH0T/P
	PvDSyo9j0VwWSzmcW+5UgwG3xcDdz+1/3EzghlprGOPOsvaLU3mi7gtYOuCjdG5JtaFqQq0tnqv
	LuqEEaMdSK60W5JcNpIK6lo27A4xo9WtxBVEF0H5Q+wkZ1YMfa/kED1Pc1UfSTDAoct6vJC6c+H
	H9StzarKaqPvTqwqyWbmGg9471fNGuijtgcjJcN0Hdne53oX0x6q18ZzM1vOnixqI0F1o2fP3eS
	vkwJbitvWvtYfYmuArecynL5dDoe+Ictmwm/w9mGBZ+FR/hK0lV+RlF5BTg8bWewngijA9inZea
	hx4T/B1g/gTsFmseOvexhzVSOnsOIgcuxgW5U3MS/SmVbBArk5kotlP1QB+0xHqOw2/XsnPAQbH
	VkoOCrIrKKbkOECe1U6GKbagrkeJ7vd/SltSKMKGwvFH2V2OY2z71EimUjBDnwqcrdFAsL0Scjn
	aztfLoyzwdMwDFlfCKCOLxCNslDU
X-Received: by 2002:a5d:5e01:0:b0:492:2b36:a149 with SMTP id ffacd0b85a97d-4aa59ffe3c1mr78138341f8f.25.1796051585297;
        Mon, 30 Nov 2026 07:13:05 -0800 (PST)
Received: from runham-think ([141.5.46.228])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d1bsm67399534f8f.8.2026.11.30.07.13.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:13:04 -0800 (PST)
From: MahnurA <s.mahnur.a@gmail.com>
To: bpf@vger.kernel.org,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Song Liu <song@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Syeda Mahnur Asif <s.mahnur.a@gmail.com>
Subject: [BUG] KASAN: slab-use-after-free in bpf_skc_to_* via fexit on sk_common_release
Date: Mon, 30 Nov 2026 16:12:12 +0100
Message-ID: <20261130151212.504961-1-s.mahnur.a@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Syeda Mahnur Asif <s.mahnur.a@gmail.com>

Hi,

While running an fexit BPF program on sk_common_release() that calls
bpf_skc_to_tcp_sock(), my fuzzer hit a KASAN slab-use-after-free during network
namespace teardown.

Reproduced on Kernel: Kernel: 7.4.0-rc4 
(built from the mainline v7.4-rc4 tarball)

sk_common_release() drops the last reference to sk and frees it. The fexit
program then runs on the freed pointer and bpf_skc_to_* helpers read
sk->sk_state, tripping KASAN. The IGMP control socket created in
igmp_net_init() has no other holders, so the free happens inside the traced
function and netns teardown reproduces it reliably.

Reproducer: 

BPF program: Any bpf_skc_to_* helper taking the sk from the context as the argument

Trigger: C program (any short-lived network namespace should trigger it)

#define _GNU_SOURCE
#include <sched.h>
#include <unistd.h>

int main(void)
{
    unshare(CLONE_NEWNET);
    return 0;               
}

KASAN splat below. I can test patches. 


[ 1983.388616] BUG: KASAN: slab-use-after-free in bpf_skc_to_tcp_sock (./include/net/sock.h:2295 net/core/filter.c:12345 net/core/filter.c:12343)
[ 1983.388631] Read of size 1 at addr ffff888102f48912 by task kworker/u4:0/13
[ 1983.388637]
[ 1983.388643] CPU: 0 UID: 0 PID: 13 Comm: kworker/u4:0 Not tainted 7.4.0-rc4 #2 PREEMPT(full)
[ 1983.388652] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[ 1983.388658] Workqueue: netns cleanup_net
[ 1983.388671] Call Trace:
[ 1983.388673]  <TASK>
[ 1983.388678]  dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
[ 1983.388687]  print_report (mm/kasan/report.c:378 mm/kasan/report.c:482)
[ 1983.388714]  kasan_report (mm/kasan/report.c:595)
[ 1983.388766]  bpf_skc_to_tcp_sock (./include/net/sock.h:2295 net/core/filter.c:12345 net/core/filter.c:12343)
[ 1983.388773]  bpf_prog_76aaea67dcf4f15b_bpf_prog4321+0x3b/0x3f
[ 1983.388786]  bpf_trampoline_6442594000+0x64/0xd3
[ 1983.388792]  ? ip_mc_drop_socket (net/ipv4/igmp.c:2898)
[ 1983.388803]  udp_lib_close (./include/net/udp.h:322)
[ 1983.388814]  inet_release (net/ipv4/af_inet.c:443)
[ 1983.388824]  sock_release (net/socket.c:735 net/socket.c:763)
[ 1983.388843]  igmp_net_exit (./include/net/inet_common.h:72 net/ipv4/igmp.c:3245)
[ 1983.388851]  ops_undo_list (net/core/net_namespace.c:200 net/core/net_namespace.c:253)
[ 1983.388885]  cleanup_net (net/core/net_namespace.c:713)
[ 1983.388916]  process_one_work (kernel/workqueue.c:3495)
[ 1983.388955]  worker_thread (kernel/workqueue.c:3578 kernel/workqueue.c:3659)
[ 1983.388973]  kthread (kernel/kthread.c:436)
[ 1983.388992]  ret_from_fork (arch/x86/kernel/process.c:158)
[ 1983.389024]  ret_from_fork_asm (arch/x86/entry/entry_64.S:245)
[ 1983.389042]  </TASK>
[ 1983.389045]
[ 1983.389048] Allocated by task 88:
[ 1983.389052]  kasan_save_stack (mm/kasan/common.c:57)
[ 1983.389062]  kasan_save_track (mm/kasan/common.c:79)
[ 1983.389069]  kasan_save_alloc_info (mm/kasan/generic.c:585)
[ 1983.389076]  __kasan_slab_alloc (mm/kasan/common.c:354 mm/kasan/common.c:380)
[ 1983.389084]  kmem_cache_alloc_noprof (./include/linux/kasan.h:257 mm/slub.c:4720 mm/slub.c:5033 mm/slub.c:5047)
[ 1983.389092]  sk_prot_alloc (net/core/sock.c:2275 (discriminator 2))
[ 1983.389101]  sk_alloc (net/core/sock.c:2337)
[ 1983.389107]  inet_create (net/ipv4/af_inet.c:334 net/ipv4/af_inet.c:260)
[ 1983.389113]  __sock_create (net/socket.c:1679)
[ 1983.389120]  sock_create_kern (net/socket.c:1755)
[ 1983.389128]  inet_ctl_sock_create (net/ipv4/af_inet.c:1642)
[ 1983.389135]  igmp_net_init (net/ipv4/igmp.c:3223)
[ 1983.389143]  ops_init (net/core/net_namespace.c:137)
[ 1983.389149]  setup_net (net/core/net_namespace.c:448)
[ 1983.389164]  copy_net_ns (net/core/net_namespace.c:589)
[ 1983.389171]  create_new_namespaces (kernel/nsproxy.c:132)
[ 1983.389182]  unshare_nsproxy_namespaces (kernel/nsproxy.c:234 (discriminator 4))
[ 1983.389190]  ksys_unshare (kernel/fork.c:3306)
[ 1983.389190]  __x64_sys_unshare (kernel/fork.c:3372 kernel/fork.c:3370 kernel/fork.c:3370)
[ 1983.389190]  x64_sys_call (./arch/x86/include/generated/asm/syscalls_64.h:273)
[ 1983.389190]  do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
[ 1983.389190]  entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
[ 1983.389190]
[ 1983.389190] The buggy address belongs to the object at ffff888102f48900
[ 1983.389190]  which belongs to the cache UDP of size 1984
[ 1983.389190] The buggy address is located 18 bytes inside of
[ 1983.389190]  freed 1984-byte region [ffff888102f48900, ffff888102f490c0)
[ 1983.389190]
[ 1983.389190] The buggy address belongs to the physical page:
[ 1983.389190] page: refcount:0 mapcount:0 mapping:0000000000000000 index:0xffff888102f491c0 pfn:0x102f48
[ 1983.389190] head: order:3 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount:0
[ 1983.389190] flags: 0x200000000000240(workingset|head|node=0|zone=2)
[ 1983.389190] page_type: f5(slab)
[ 1983.389190] raw: 0200000000000240 ffff888102d29040 ffff888102d28308 ffff888102d28308
[ 1983.389190] raw: ffff888102f491c0 00000002000e0002 00000000f5000000 0000000000000000
[ 1983.389190] head: 0200000000000240 ffff888102d29040 ffff888102d28308 ffff888102d28308
[ 1983.389190] head: ffff888102f491c0 00000002000e0002 00000000f5000000 0000000000000000
[ 1983.389190] head: 0200000000000003 fffffffffffffe01 00000000ffffffff 00000000ffffffff
[ 1983.389190] head: 0000000000000000 0000000000000000 00000000ffffffff 0000000000000008
[ 1983.389190] page dumped because: kasan: bad access detected
[ 1983.389190]
[ 1983.389190] Memory state around the buggy address:
[ 1983.389190]  ffff888102f48800: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
[ 1983.389190]  ffff888102f48880: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
[ 1983.389190] >ffff888102f48900: fa fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
[ 1983.389190]                          ^
[ 1983.389190]  ffff888102f48980: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
[ 1983.389190]  ffff888102f48a00: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
[ 1983.389190] ==================================================================
