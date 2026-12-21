Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848316;
	b=kzvGgK23ZOIZXY+GZqHWlstbSLZmATlYPiWH/UktOXzY6xiM1jlGlySA3p0IAacfJ95s
	 uxmUNd38xqoFrO9MlEeK+bI0SYJd/MC0d2LGo7SxneGKdxCE9eTzphILYvFnpxojBVpzS
	 f1tJL6IicQKPfLeHRsh48CWCCfPmJs3ctIAJDzUQHE5Y4bR1iPZgrFE7J5EoSgKHcBFmQ
	 mvvhriN0Z0kuQDkhXCsvWtGBknOrSOvwb0Nc9Ys4IYiTfbI6jIlkqCjingQioGT4t8w4u
	 Krf0AqQnpqAzie/Sb9Qo5cMWC6qfrfIdEmPe9pUSOMHf8Nj42ctVyhd3IWrptxEvtjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848316;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=4T2VEZro4KuzH7UhVhNRwtY7tjiTx0oH5QaLEq8zZEc=;
	b=JuTNNQeaKGdydbFWkhWXJc7ivdN/3B6K+rfy8kuznrT994NIm2pfGmXUw82WtgBQM0TE
	 VME6SJRGrsfD5zY9GixRqBnhNgSiizbSeZQjAQ0fYOq9oFgWakjr37lGndz4EyWUejCyJ
	 xSk/4uoReosKGJQLYKAcBo8L1sk1QeAuJoI/c+6lGEtlyzVdhLedlo2/hGohCVOkvDrNK
	 BlUB4dAKDIHko995/K8qDd73mOy3Htw/Mw0CY94DU5my41YWFjmnEOQEnQZtcfujBmT5a
	 IuKbVgU7Wh2jlW+aS291EKphKSBmVmKayCfcpcygmEBEIEyJWdcv9Cz7xUcagE/m8vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 526C8606A31A
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 10:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 526C8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-51cddc2451aso1546802b6e.0
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 02:18:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848315; x=1798453115;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4T2VEZro4KuzH7UhVhNRwtY7tjiTx0oH5QaLEq8zZEc=;
        b=rAMK8JkRlGrEhfUE8ol8cZf7y4Xndb4WZn2IAA9N3bIXETBMgelNsVHcljtwWwzaCk
         LBNGub7ns61Nhc4BySWPo/gd37Ndpoz3l0mRiPEV0azvCqPFmXUMOESPtuEcmUKm1gq6
         zWTYj7clDl9ZK1INAm5kGfxEl2ScAkyAn8XdKQ87Xxbo52mzjQYQIgVM9ipM9lnxraKU
         1DvQUlbMtwoYBHTEgbHSiMrgbX/GHZoQqbpmeHUT9ULhQZ9/waiucpswIe/5F9XM3oio
         NlGCBQi3pOYLRN7N+RmpAU3vUvaLhMLi0ODLJBY2lLWsxPZ4YQ3qaP65Jaa1unMR6q99
         lEZw==
X-Forwarded-Encrypted: i=1; AL+hErFDWe32EmseL3dA5iwGiRJEaWWT8ZtFuokJtBdpxzg5tQE5zH6KAfQGzrcXvcLj/80XqYg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzcBAYKrplsorhXvwySpGubXaJ3k7YOr4/z4miJ26vOptWF1FB
	RVXleB5+gJ9AoHvcdvv84qGgX3bZDjc+smqU7XUfInxJ54MX22sGEwA40waOAd1NblA4eWDsS9q
	Nw4JwpvIZdWh+CoRr6V5/y9qzecUUyDzBGXvCcJfX8Q0AbwI4S8GKby8IHvg=
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6809:396:10b0:587:159b:ebfd with SMTP id
 5614622812f47-587159bef6bmr1910242b6e.68.1797848315353; Mon, 21 Dec 2026
 02:18:35 -0800 (PST)
Date: Mon, 21 Dec 2026 02:18:35 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b28fcfb.649a30c8.2d8e6e.0236.GAE@google.com>
Subject: [syzbot] [bpf?] WARNING in reg_bounds_sanity_check (3)
From: syzbot <syzbot+2f71e62a78c78f5a4bf9@syzkaller.appspotmail.com>
To: andrii@kernel.org, ast@kernel.org, bpf@vger.kernel.org, 
	daniel@iogearbox.net, eddyz87@gmail.com, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, john.fastabend@gmail.com, jolsa@kernel.org, 
	linux-kernel@vger.kernel.org, martin.lau@linux.dev, memxor@gmail.com, 
	song@kernel.org, syzkaller-bugs@googlegroups.com, yonghong.song@linux.dev
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    d36794e01533 nospec: hide the resulting array index mask f..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=123419e9580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=7bf37511ce654f4a
dashboard link: https://syzkaller.appspot.com/bug?extid=2f71e62a78c78f5a4bf9
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=10f27e4b580000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=136b08ed580000

Downloadable assets:
disk image (non-bootable): https://storage.googleapis.com/syzbot-assets/98fce4d0b21b/non_bootable_disk-d36794e0.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/641315b5f80a/vmlinux-d36794e0.xz
kernel image: https://storage.googleapis.com/syzbot-assets/680554903fa8/bzImage-d36794e0.xz

The issue was bisected by AI to:

commit 0892ef2a7ef31e8dcf16706f3163aa25694da88c
Author: Eduard Zingerman <eddyz87@gmail.com>
Date:   Fri Oct 9 10:47:37 2026 +0000

    bpf: Representation for intervals with steps

reasoning:      https://syzkaller.appspot.com/ai_job?id=7bc964f2-9227-4209-ab66-ad7e4f0d2544

AI-generated root cause summary:
During scalar evolution (SCEV) loop widening in bpf_widen_scev_regs(), register
r8 is widened to a range with a non-power-of-two stride (step=426+513). When a
subsequent conditional jump tests a 32-bit equality condition on r8 (w8 !=
0x76), the verifier does not detect that no integer congruent to 426 mod 513 in
the 64-bit range can have a 32-bit subregister equal to 0x76, allowing the dead
branch to be explored. On the subsequent loop iteration's ALU instruction (r8 +=
-513), 32-bit and 64-bit bounds deduction in reg_bounds_sync() narrows r64 to a
span smaller than 2^32, causing cnum64_intersect_linear() and
deduce_bounds_32_from_64() to empty r32 (cnum32_is_empty). The resulting empty
bounds are caught by reg_bounds_sanity_check(), triggering a verifier_bug
WARNING.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=2f71e62a78c78f5a4bf9

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+2f71e62a78c78f5a4bf9@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 0892ef2a7ef3 ("bpf: Representation for intervals with steps")

------------[ cut here ]------------
verifier bug: REG INVARIANTS VIOLATION (alu): range bounds violation r64={.base=0xffffffc9, .size=0xfffffe1f} r32={.base=0xffffffff, .size=0xffffffff} var_off=(0xfffffe75, 0x100000000) step=426+513
WARNING: kernel/bpf/verifier.c:2451 at reg_bounds_sanity_check+0x1d5/0xf60 kernel/bpf/verifier.c:2451, CPU#2: syz.0.17/5999
Modules linked in:
CPU: 2 UID: 0 PID: 5999 Comm: syz.0.17 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
RIP: 0010:reg_bounds_sanity_check+0x1ed/0xf60 kernel/bpf/verifier.c:2451
Code: 03 80 3c 07 00 0f 85 cd 0b 00 00 48 8d 3d 6b c7 49 10 41 50 56 51 ff 75 88 52 4d 8b 46 30 48 8b 4d 90 48 8b 55 a8 48 8b 75 98 <67> 48 0f b9 3a 48 89 da 48 83 c4 28 48 b8 00 00 00 00 00 fc ff df
RSP: 0018:ffffc900034b71f8 EFLAGS: 00010246
RAX: dffffc0000000000 RBX: ffff88802ceed2c2 RCX: 00000000ffffffc9
RDX: ffffffff8c1998c0 RSI: ffffffff8c19e7e0 RDI: ffffffff926f4700
RBP: ffffc900034b72b8 R08: 00000000fffffe1f R09: 00000000ffffffff
R10: ffffc900034b7354 R11: 0000000000000000 R12: ffff88802ceed2bc
R13: ffff88802ceed298 R14: ffff88802ceed280 R15: ffff88802ceed2b0
FS:  0000555590de6500(0000) GS:ffff8880d464d000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000001b30163fff CR3: 000000003e2c2000 CR4: 0000000000352ef0
Call Trace:
 <TASK>
 check_alu_op+0x6b6/0x4780 kernel/bpf/verifier.c:18102
 do_check_insn kernel/bpf/verifier.c:20369 [inline]
 do_check kernel/bpf/verifier.c:20815 [inline]
 do_check_common+0x4418/0xbf70 kernel/bpf/verifier.c:22067
 do_check_main kernel/bpf/verifier.c:22169 [inline]
 bpf_check+0x7ee2/0xa1b0 kernel/bpf/verifier.c:24241
 bpf_prog_load+0x1c69/0x2d80 kernel/bpf/syscall.c:3174
 __sys_bpf+0x146f/0x4b60 kernel/bpf/syscall.c:6483
 __do_sys_bpf kernel/bpf/syscall.c:6605 [inline]
 __se_sys_bpf kernel/bpf/syscall.c:6602 [inline]
 __x64_sys_bpf+0xce/0x140 kernel/bpf/syscall.c:6602
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f0ad81a9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007ffd541a8158 EFLAGS: 00000246 ORIG_RAX: 0000000000000141
RAX: ffffffffffffffda RBX: 00007f0ad8435fa0 RCX: 00007f0ad81a9c99
RDX: 0000000000000094 RSI: 0000200000000280 RDI: 0000000000000005
RBP: 00007f0ad823d203 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 0000000000000000 R14: 00007f0ad8435fa0 R15: 00007f0ad8435fa0
 </TASK>
----------------
Code disassembly (best guess):
   0:	03 80 3c 07 00 0f    	add    0xf00073c(%rax),%eax
   6:	85 cd                	test   %ecx,%ebp
   8:	0b 00                	or     (%rax),%eax
   a:	00 48 8d             	add    %cl,-0x73(%rax)
   d:	3d 6b c7 49 10       	cmp    $0x1049c76b,%eax
  12:	41 50                	push   %r8
  14:	56                   	push   %rsi
  15:	51                   	push   %rcx
  16:	ff 75 88             	push   -0x78(%rbp)
  19:	52                   	push   %rdx
  1a:	4d 8b 46 30          	mov    0x30(%r14),%r8
  1e:	48 8b 4d 90          	mov    -0x70(%rbp),%rcx
  22:	48 8b 55 a8          	mov    -0x58(%rbp),%rdx
  26:	48 8b 75 98          	mov    -0x68(%rbp),%rsi
* 2a:	67 48 0f b9 3a       	ud1    (%edx),%rdi <-- trapping instruction
  2f:	48 89 da             	mov    %rbx,%rdx
  32:	48 83 c4 28          	add    $0x28,%rsp
  36:	48 b8 00 00 00 00 00 	movabs $0xdffffc0000000000,%rax
  3d:	fc ff df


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
