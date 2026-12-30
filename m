Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646264;
	b=VVBJpKkbLTLoIgwY0k9jdVe0E9JrJ2mBM9Bfn0PPsgjKzLsxicZoTR08b8WqroPtrg5E
	 W/ou6ocHYEJymlUeHrBEP8N3goKcZUVO9ZzFYaWyrY4RiD9aufyWtcxj5NpdL2We6y8M6
	 VFD78yYAkGua5pl5p2Jp2QQmZPqvwmg8QaHnTK1kfBHbPiTwAExXTeIzhNojwwCY3k0Oc
	 KQiAXiJWdlI51fsM2KBx8CnVQ+3JoAQUfb80YB2hN6+0tYS4xJpevd9R09eAZKPU5d5dj
	 pXydr4QpnRrx6ItfOPX1YgzzN8My4zC/wpZ4u7y+hw7PPaApk/7C0vDqBVFEMnPJW8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:From:
	 To:Cc:Subject;
	bh=OibjF+heGrj9CsrMElYOhPJYktBvLreHIcPuXWoEnao=;
	b=1LwUUbipbGiAqaqJTIIihULlNkhbbZqMhof6DmpFJurlKmG0g9MrsJB8rAw1hR9Pb/3P
	 52RIRP8omAGvEP0XRXClbUDd2guCuKuFmuiLMbbtnqht1cMrzlhBAvQHBivmsX3SzLF22
	 8bglTcPRzCc8nzMaAYvMFC93l2sB3aaLwNDmvqfVXvLoOJwg/X3OqQ1T1To3j0D22RdLz
	 6hAIcs5t4WqsQraYc/0Ifqjw/jshLdynSom3NfSwIBxzEmGYcRvgf8mFOZHi2A/Qub4Lt
	 L87CQYBy9XEseoGqSd0osbmfBuLEztxaCMLqItgUO65W5BFPjN2h6aSDBmZz+E3EMKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=W9NzMdy9;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2C02606A31F
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 15:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2C02606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=W9NzMdy9
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38aa67866a5so979806eec.2
        for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 07:57:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1798646263; x=1799251063; darn=vger.kernel.org;
        h=subject:cc:to:from:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OibjF+heGrj9CsrMElYOhPJYktBvLreHIcPuXWoEnao=;
        b=W9NzMdy90iwN9mb7izZarw/JBIftDeuHAR5y7g/asGHaXgNyoQrIGbRYriY/fZ5NLf
         GpYJnZJFAUnwoDkRKVs42JHt/NoGCc06zaRBXX+b7H2dXSZlXt00fdyBIIsAintnRC8A
         F7/Zp2vd3i2O+VpM9qiXLyXZBZMZM3RKIy1bNTE/uQ31uWxqZErU0iOmomxRrxKgvUSN
         rY+MlXNOl71v4+3aj8xzthwa+znw65cA7yWklkjLOjFYvq4PhDr6gf/rgB9xkeolheI+
         IwHMVWJibkxrG1BJwMGICzv3kEgNx5fIVEX/q7WGEgS6t4fzcrmq1Vqn+KV4z/ac3o1t
         4THQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646263; x=1799251063;
        h=subject:cc:to:from:date:message-id:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OibjF+heGrj9CsrMElYOhPJYktBvLreHIcPuXWoEnao=;
        b=YtReW4WUxsq9G9YItCvLI6hSx6qWzyodndN8nBvaDdcc11jreoszyv5f/Y0kyhv077
         8oQFnYZLv5ICJyPmeDX1q1BVHJ0Ii5Cdnttv39zVy8U49rZihy09YeZO1Zqk6dEMxP7W
         uoZmWQ4R5Vw437IEuKRJvwPW1pW2qxUGfyvy5g3Nrjn8M8mhjLhKRVSoR6h2XDCv1K5k
         cit9p7HVe9lrvBvcmaUCjyN7eOXdqMOmkhhZgLdQ8b9QMFIZsr3iKwV9e9GzzmpgNyIy
         Au/iDBD0U8OBWGfRYaQfXIvnNUUN5X8HGwuzDPazxMH6TICQrBwwwuflb30RDyJsy9cM
         4cjg==
X-Gm-Message-State: AB4q+uHhBYU3EKwDdfl+wKNqVV2YAr2ehTlQWZp5bViN3QZuJBT2eqwC
	iWNwkMuDeeT58NrAM3rf4ns+ZYvcsKnf0JTU8ir9LCKZEXm5Nnq2Gl+jxnxtT2NiUw==
X-Gm-Gg: AZFdTZcJ8mJOA9TtFeOtQ0h6WcYzuDTpjN9k1lvofwQePnryaCp6JgPXwmZSdMU+bAa
	OyDmah9eVptW2FEzrti0V7o8ixs2WvQIG87Lfdsya/19b9HM0WdROWVlZxlZwDyjprOuXmeUeUU
	GPol6hGeS/OsQJ1VOY2x23cRhCT5NPEKpCIWQgdRYnPD88m8hgl8TrIMsZOu5ZlATaBSGfCm8gu
	PpKkCHomXNojuOJflMY+TryyoeQB8XjiYITv0hlxfwp3XQk074im9VPwJ1L9KPn5Zsosb1C5rt5
	MD5UjbC9StunIdCnyczAccRAys+33R2Wj4+2vJdQletZmiTm6rLp9mzAVQfxowTRBCsXHh3YwP3
	DWOzw1qLyhm54QzDg+Iqj51668HBYAI128pMrUTzZzxW5MzTwypAqEm6qq5lBpgm/EJpySGAftl
	cVJn2RQVauwOOEQWbD3KNJVtL9BG8aoPed2JHNFawhDVvRW2bzUCWET3rCm4jGZldtzQxYQszbg
	5hUNigmWqShpMCxWDBlCI9zL4oaiZAmM/dT7vhMMPgqx6XUD7w6M6KkAqQK3N0cPeE6rXaJN7M6
	7AnVDFDP8zdMjiCqKbdmih1RT5OSmPxv4Fg=
X-Received: by 2002:a05:7023:c9d9:10b0:1c6:e976:edb0 with SMTP id a92af1059eb24-1c9b590f6f7mr36701800c88.2.1798646262836;
        Wed, 30 Dec 2026 07:57:42 -0800 (PST)
Received: from 25-bpf-unpriv-disabled-lock.eml ([2607:fb91:4185:7cd1:5f20:2b64:a0bc:3a59])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm114659161c88.11.2026.12.30.07.57.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:57:42 -0800 (PST)
Message-ID: <6b3529f6.7c78b52d.2de4e7.10ec@mx.google.com>
Date: Wed, 30 Dec 2026 07:57:42 -0800 (PST)
From: Rahul Priolkar <rahul.priolkar@asu.edu>
To: "Alexei Starovoitov" <ast@kernel.org>,
 "Daniel Borkmann" <daniel@iogearbox.net>,
 "John Fastabend" <john.fastabend@gmail.com>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>,
 "Ihor Solodrai" <ihor.solodrai@linux.dev>
Cc: bpf@vger.kernel.org
Subject: [BUG] bpf: a successful administrative lock on unprivileged BPF can be lost
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Hello,

We have identified a race in the kernel.unprivileged_bpf_disabled sysctl.
Writing 1 is supposed to disable unprivileged BPF until reboot, but a
concurrent write of 0 can undo a successful write of 1. Both writers
in our test had CAP_SYS_ADMIN.

bpf_unpriv_handler() reads the current value before parsing the input and
uses that earlier value to decide whether the setting is locked. It then
parses the new value into a local copy, checks the stale locked decision,
and stores the local copy without a lock. A write of 0 that read the old
value (2) before the write of 1 completed can pass the check and
overwrite the accepted 1 with 0.

Starting from unprivileged_bpf_disabled = 2:

  T1: write "0"                    T2: write "1"
    |                                 |
    |-- locked_state = 0              |
    |   (from value 2)                |
    |   parsing ...                   |
    |                                 |
    |                                 |-- locked_state = 0
    |                                 |   (from value 2)
    |                                 |   unprivileged_bpf_disabled = 1
    |                                 |   write returns success
    |                                 |
    |-- no EPERM                      |
    |   unprivileged_bpf_disabled = 0

We reproduced the issue on v7.4 (87b69755cfd3) using x86_64 KVM guests.
On v7.4, one of five concurrent boots showed the data race manifesting:
the write of 1 was accepted but overwritten before the lock finally
stuck. The other four boots locked on the first round, and the
serialized control showed no bypass.

[   15.879114][ T5047] BUG: KCSAN: data-race in bpf_unpriv_handler / bpf_unpriv_handler
[   15.879128][ T5047] 
[   15.879131][ T5047] write to 0xffffffff8b69de00 of 4 bytes by task 5046 on cpu 0:
[   15.879136][ T5047]  bpf_unpriv_handler+0x144/0x1c0
[   15.879142][ T5047]  proc_sys_call_handler+0x34f/0x580
[   15.879149][ T5047]  proc_sys_write+0x2c/0x40
[   15.879154][ T5047]  vfs_write+0x775/0x800
[   15.879161][ T5047]  __x64_sys_pwrite64+0x137/0x190
[   15.879168][ T5047]  x64_sys_call+0x2490/0x2660
[   15.879175][ T5047]  do_syscall_64+0x171/0x590
[   15.879182][ T5047]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   15.879187][ T5047] 
[   15.879189][ T5047] write to 0xffffffff8b69de00 of 4 bytes by task 5047 on cpu 3:
[   15.879193][ T5047]  bpf_unpriv_handler+0x144/0x1c0
[   15.879197][ T5047]  proc_sys_call_handler+0x34f/0x580
[   15.879203][ T5047]  proc_sys_write+0x2c/0x40
[   15.879208][ T5047]  vfs_write+0x775/0x800
[   15.879214][ T5047]  __x64_sys_pwrite64+0x137/0x190
[   15.879220][ T5047]  x64_sys_call+0x2490/0x2660
[   15.879226][ T5047]  do_syscall_64+0x171/0x590
[   15.879232][ T5047]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   15.879237][ T5047] 
[   15.879238][ T5047] value changed: 0x00000002 -> 0x00000000
[   15.879241][ T5047] 
[   15.879243][ T5047] Reported by Kernel Concurrency Sanitizer on:
[   15.879248][ T5047] CPU: 3 UID: 0 PID: 5047 Comm: bpf-unpriv-lock Not tainted 7.4.0 #1 PREEMPT(full) 
[   15.879255][ T5047] Hardware name: QEMU Ubuntu 26.04 PC (i440FX + PIIX, 1996), BIOS 1.17.0-debian-1.17.0-1ubuntu1 04/01/2014

Could you please confirm this finding with the unprivileged BPF lock?

Thank you,
Rahul Priolkar
