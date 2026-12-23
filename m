Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798051365;
	b=as8vMi2T2RWOgHIG6v3x2BMuuZkzCtx84iqJPtLA17Hft/Tlj6i3J9EFsYE1pp8P2uAd
	 J2IHuARt8bPwYOURiyKk42/bhj1Z8O8a5BX5NXddYM056VfqNEENp/SjLwXGSPZpNbCdx
	 S97ZyMuHLNI+IUlgKuX6Dh2o41WFhW2ANlu/TaLnt7JllrgvLdnQSx9M3qblIroMA5pQd
	 NrHzXwVegB6WZY6A+kPcchdNW85SrHoEkDC1GCjbaKN+DSnJquPxJAYA8u6ce6GI2z2Up
	 zzyTcAxqNYyoEaFMUAoj9XVHMJmqRpyZSmHGjUCtHYPdy4T3QFq49rJ5BPABgd1ICOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798051365;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=UxZAKyDQS/gQpZcsXQwuhskfFORya1S45cF70ZJIBhs=;
	b=aP6wZ86N9m76gpkYoKRbszhVTELg3qpSkkbMQEnZyh0Olwh/epH+1ugiJ9N1jNPeeL0/
	 /REcS2qsUrIo0wKKR0PMSSVUuPbi5rfInvdf9XNK5iq7kJmYqsGlt1PMHq128PxHowlvW
	 BujV5oj0nzqSvzLRymL3Qs5pqbTgMAJ893OJJWFj1/NPXlKTKOL9XL3NMGOe0fNiDO+Aa
	 ZzMPwi7KAPlouQ+irAtFfe5rXM39ODfjX44VQ34dTQmLueoDRoXvhmiauSoCZl+ObDQT4
	 /YaobTu3khz7eA2kmDFjeHhAiWG3b+xBsT4vLvZ8PkMNVwltrM+lvKGQBX2fejgATLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9747C606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 18:42:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9747C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-53c4858eb76so765899b6e.1
        for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 10:42:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798051363; x=1798656163;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UxZAKyDQS/gQpZcsXQwuhskfFORya1S45cF70ZJIBhs=;
        b=IQE6mA/u0rgSkCQv17SH1LA838KV05zQ7J9YKr/BIHtx+NvuHufa9D4KGw7woVoYKG
         SjJReVQXhEaVZBE7BejEvuLdGgk8NSjN2VHmzCG3NolRbVznGkq6GYTKBhsl76wQt7Fn
         wZCp2f89JMZ/YFlSI/YXKil6xjcO1azJIxuG7StGn8MdPmet2bRd1enCIX8PZ2lliuoB
         1HgGOX0VWNT7v5AUG8CoUxwQ8XZi9NQDBobCCBB+8iy0leE4cJJvFgqyE7Z1yNMsDtt5
         eYRZihlesZWdrp7FnFQxrbeCDa/gfaUhY/gf1TmhGxPT2B56OFxrT+JqLijO1/iQYQJ7
         E1Cg==
X-Forwarded-Encrypted: i=1; AL+hErEGmuGiptfpIfO9k3TwVV1gGIuBc1F6JeE0mS5HNmEQEQ35uFQNNIDQXoVHKQ5eCGGWnY8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHi662UXjQf0c/zI+jFeEM7JUangYeoagTiKS76QHGrlqe98g7l
	VBhtwu699Y7Kes8Eunv+5HLWqiQiPPlPUWS38frbg1ptIrQEH9HwWKXgvTxRpBIbK3DtHKOoUQT
	n7bwNjHIgtDoDJX7g0MX31MtT5kxk3eLmdO7uXg69Ge5OMdwUHN1LiDRwzx8=
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4fe3:b0:580:4e95:e93b with SMTP id
 5614622812f47-5899e5aede7mr5990598b6e.40.1798051363601; Wed, 23 Dec 2026
 10:42:43 -0800 (PST)
Date: Wed, 23 Dec 2026 10:42:43 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2c1623.eb87b31e.378437.0012.GAE@google.com>
Subject: [syzbot] [bpf?] KMSAN: uninit-value in check_ptr_to_map_access
From: syzbot <syzbot+b91a44b39eb17d062f5c@syzkaller.appspotmail.com>
To: andrii@kernel.org, ast@kernel.org, bpf@vger.kernel.org, 
	daniel@iogearbox.net, eddyz87@gmail.com, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, john.fastabend@gmail.com, jolsa@kernel.org, 
	kafai@fb.com, linux-kernel@vger.kernel.org, martin.lau@linux.dev, 
	memxor@gmail.com, rdna@fb.com, song@kernel.org, 
	syzkaller-bugs@googlegroups.com, yonghong.song@linux.dev
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    204d9a62039b Merge tag 'liveupdate-v7.5-rc1' of git://git...
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=14fb9fbb580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=e827de4d0c646b4
dashboard link: https://syzkaller.appspot.com/bug?extid=b91a44b39eb17d062f5c
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/8ab3b45173a6/disk-204d9a62.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/e76b1142288d/vmlinux-204d9a62.xz
kernel image: https://storage.googleapis.com/syzbot-assets/1520606c3d42/bzImage-204d9a62.xz

The issue was bisected by AI to:

commit 41c48f3a98231738c5ce79f6f2aa6e40ba924d18
Author: Andrey Ignatov <rdna@fb.com>
Date:   Fri Jun 19 21:11:43 2020 +0000

    bpf: Support access to bpf map fields

reasoning:      https://syzkaller.appspot.com/ai_job?id=1b4e9fee-b7d8-487f-9074-db0c3e205797

AI-generated root cause summary:
In check_ptr_to_map_access() (kernel/bpf/verifier.c:6914), the local variable
`u32 btf_id` is declared uninitialized and passed to btf_struct_access() at line
6955. When a BPF program reads a scalar field (WALK_SCALAR -> SCALAR_VALUE) or a
pointer to a non-struct field (WALK_PTR_UNTRUSTED -> PTR_TO_MEM) from a
CONST_PTR_TO_MAP register, btf_struct_access() returns without writing
*next_btf_id. check_ptr_to_map_access() then passes the uninitialized btf_id by
value to mark_btf_ld_reg() at line 6960, triggering a KMSAN uninit-value report
under CONFIG_KMSAN_CHECK_PARAM_RETVAL=y even though mark_btf_ld_reg() ignores
btf_id for all types other than PTR_TO_BTF_ID.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=b91a44b39eb17d062f5c

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+b91a44b39eb17d062f5c@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 41c48f3a9823 ("bpf: Support access to bpf map fields")

=====================================================
BUG: KMSAN: uninit-value in check_ptr_to_map_access+0xe5f/0xec0 kernel/bpf/verifier.c:7456
 check_ptr_to_map_access+0xe5f/0xec0 kernel/bpf/verifier.c:7456
 check_mem_access+0x2fb6/0x3ee0 kernel/bpf/verifier.c:7990
 check_load_mem+0xfbf/0x1a60 kernel/bpf/verifier.c:8107
 do_check_insn+0x1cae/0x11f00 kernel/bpf/verifier.c:21664
 do_check_block kernel/bpf/verifier.c:23295 [inline]
 do_check kernel/bpf/verifier.c:23429 [inline]
 do_check_common+0xbc2a/0x19140 kernel/bpf/verifier.c:24785
 do_check_main kernel/bpf/verifier.c:24892 [inline]
 check_funcs+0xffb/0x2d90 kernel/bpf/verifier.c:25168
 check_pass kernel/bpf/verifier.c:25186 [inline]
 do_check_all kernel/bpf/verifier.c:25456 [inline]
 do_check_mains+0x3760/0xbb20 kernel/bpf/verifier.c:25712
 bpf_check+0x7637/0x78a0 kernel/bpf/verifier.c:27994
 bpf_prog_load+0x1f5/0xd70 kernel/bpf/syscall.c:3367
 __sys_bpf+0x16a4/0x1860 kernel/bpf/syscall.c:6764
 __do_sys_bpf kernel/bpf/syscall.c:6886 [inline]
 __se_sys_bpf kernel/bpf/syscall.c:6883 [inline]
 __x64_sys_bpf+0x111/0x310 kernel/bpf/syscall.c:6883
 x64_sys_call+0x1203/0x3350 arch/x86/include/generated/asm/syscalls_64.h:322
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x12b/0x360 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Uninit was stored to memory at:
 check_ptr_to_map_access+0xe58/0xec0 kernel/bpf/verifier.c:7456
 check_mem_access+0x2fb6/0x3ee0 kernel/bpf/verifier.c:7990
 check_load_mem+0xfbf/0x1a60 kernel/bpf/verifier.c:8107
 do_check_insn+0x1cae/0x11f00 kernel/bpf/verifier.c:21664
 do_check_block kernel/bpf/verifier.c:23295 [inline]
 do_check kernel/bpf/verifier.c:23429 [inline]
 do_check_common+0xbc2a/0x19140 kernel/bpf/verifier.c:24785
 do_check_main kernel/bpf/verifier.c:24892 [inline]
 check_funcs+0xffb/0x2d90 kernel/bpf/verifier.c:25168
 check_pass kernel/bpf/verifier.c:25186 [inline]
 do_check_all kernel/bpf/verifier.c:25456 [inline]
 do_check_mains+0x3760/0xbb20 kernel/bpf/verifier.c:25712
 bpf_check+0x7637/0x78a0 kernel/bpf/verifier.c:27994
 bpf_prog_load+0x1f5/0xd70 kernel/bpf/syscall.c:3367
 __sys_bpf+0x16a4/0x1860 kernel/bpf/syscall.c:6764
 __do_sys_bpf kernel/bpf/syscall.c:6886 [inline]
 __se_sys_bpf kernel/bpf/syscall.c:6883 [inline]
 __x64_sys_bpf+0x111/0x310 kernel/bpf/syscall.c:6883
 x64_sys_call+0x1203/0x3350 arch/x86/include/generated/asm/syscalls_64.h:322
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x12b/0x360 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Local variable btf_id created at:
 check_ptr_to_map_access+0xc8/0xec0 kernel/bpf/verifier.c:7410
 check_mem_access+0x2fb6/0x3ee0 kernel/bpf/verifier.c:7990

CPU: 1 UID: 0 PID: 8292 Comm: syz.1.941 Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
=====================================================


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
