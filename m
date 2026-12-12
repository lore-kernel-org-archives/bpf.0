Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797066039;
	b=lxKyPYVkctzoMIxr8LezdP15/LLr/5nsuZAUZ2p/R8U5Ai+iU/4qBOejNIeK0F4r5yvk
	 TuOSQqAYJmMjunw6pCBW0tYs+znml30GafJSFNL7hCehddECN14Dy1Ecca/DeI+0c/obX
	 0fVEBd4JX2ly5q6JNQ/uTGSI+5bPgmD+VMA9GrQgDCGLQmlARbt5gkfXPBhi4WbCV0z8p
	 xGnPVWE0+4JvQKGJml7fAXz5u6S2F+sa94CVuChA5FexAEakl/Kk0kylo7fZGOHgergV3
	 Jl9HmLJjp/Bzn4x4AugqYeAyhVuGWJjGQ6S8cIzRwFLUHEKUN+p5XNUaKYH6FkdTXkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797066039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+haTk1Y3lGGXvPv8BR5Nmy7pS7eoeZWmrXY7qYF20LQ=;
	b=KgF1TNzuwvA2gjhB5rv1/r4LlYoQWjXi8A9BsZziMI6GCnRfZQM157XpsdIQ6LNFMWSZ
	 930Rqg1OEEi+yMi4xRiNkyJtW86i3tyOoe5rUXKA/Q35Vpvehyoqdk2ErYW0MmD0JJwMn
	 2wIpbm3qQAt0F1hMPTDwzUF7+xRGrxsdEjWkexZBLBfqRdEnFdJ331PGt89YYq8MPvdTB
	 xxji7Muf0DfnPfVtGW+2Rwcu/0zytaG7cRMHP36Hyu5KKKNIvLtvaWuPkWI3FyJat/GvP
	 s4rnQnCrJtDvALlBUskKq9KqXPs52NizjFrYMB+y2cEUiFYc+43OoyxUqoH45ryo8qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JX0SQAVR;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DF92606A327
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 09:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DF92606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JX0SQAVR
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so40856a91.0
        for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 01:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797066038; x=1797670838; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+haTk1Y3lGGXvPv8BR5Nmy7pS7eoeZWmrXY7qYF20LQ=;
        b=JX0SQAVRecVGrGAu1E9TqxH2X6cKLaZ3ZRuuPxA6pj25tw5IYGaGRWx4RK6d/+TAxr
         BsW92cCIMxlbg+LJlJvVWu1/6ORPNLmLuzMk+jEf11U9rj0NFKUibnGRWl1vYO1a6RaN
         7C6ejyyRp03wd3bUdsUiY2aacHcVgTNjXqWSRz1jCnC/RgiSySf6XFq4FHHxOFZBSBPg
         AGRmPAQ+wHRuk2Z+4CN3hqQd0vd29BA/e65kySRwFIJC5TPgmkfP0H9jDpYMTgvygit4
         xGW6D71x73OwY0c2UAS+YV5nMTK2tTPTrDvXyegWbf6l+4zjlE/kzmGOvCSZmMDsJREL
         3kmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797066038; x=1797670838;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+haTk1Y3lGGXvPv8BR5Nmy7pS7eoeZWmrXY7qYF20LQ=;
        b=qt292YzmZdyqr9UMjcDEL9/UxXRMGM+rkj3u/RkP/FU7WMj85JPq+2lOThiZTuKR0Q
         CVPYOnxRyWLIh7otkAtzElFTBcuxJyElQrrLin1CSWKTDnZSdpWSokeIeJbCDnsl/Cx3
         y+QBaIukJ5gEzRGFmE+Oju4nHq87A4scf54guJIyvvTpITC3lpTHGAmwghCK0CXdkV2B
         q1cLeEtiZfgx5NqaLNJdrLAnGN74ToMbp9Ahvab8ms9s/lgq7rBIbA/rlf5f53b63KsE
         diydsKwzjKlSe/K68B2CEBXclLu6kcom66Vs3lyNByWVyHF18cWNYLYKOhgX+piodpnk
         OfPA==
X-Forwarded-Encrypted: i=1; AL+hErEBf02UjLPMEZuQqCdpD8ctuH1/CJOddx8wG0wqmZM4KdVzFj/XDe/FRgX35O/bXUFnM5g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqxNnQPRZ0GAY44vHKFAYJ0LixUs8qbq99zKXY4OHTJvk/6zgH
	zn3/55R+TjhB85Q0V8IyMoUboBkabHXAQraUmyKJyIFV1aemotBL61dq
X-Gm-Gg: AZFdTZcejiv3Vq7HWWIIe9oaAqew0KUZXwuog27mB0wbR2WLUkjAznwizTElM1jxndV
	iT/CD4rVR9wL0uuwKIGFNLTVv7jWSImsEMzKNqtxVwzuv/IT8PXVgw/1lkp1fUNk6AIUOHndVko
	ZBS3tWj1d4FhS5pVnTIFZKhlbm6sSJ/nmVGfmBwdHHF1IkeiVfZ6K3BNmBXWeGLQTqDEWhGF8Pt
	cnVvn3DT5EIe4JtQGepak+Vnz+kyucwQAI/UwdpKRW8JHEwq39dASl6XB+WGSI1mXPPPR6UFVQg
	FdbyMp3fQjRfwfbDTSyKpzRmnkQJ0NmloK9yFuDJi+O/BK1rXfLa/wa83+JDFokbPd1yk65Tk8I
	mcV5gfIBIOj77CweCJIfyq4RzLw/vhzV97RlKxOZJd5b/parPlhCIUNSx7J+O71asd7YZ3+F7lY
	yiwqV6jre49SxmAW1oNQ8+P7PMKTFNsPxKb0tFTKGoRwsy5B2qn70eYA2T3TlT86L7v/kTpTHxP
	KsCz3s8ZOYuzno6fnGIU5QotFLkZFuTAnDdQTTP2v7VG54TgvpjaM986eUo9oKkojJ1hb5vV4oS
	3ppUcrGcT7t708FRfZc2+ckj1+nfYNiTMav/jEjuF7g4fztwKEVA4/maiSfT4Pp26xg=
X-Received: by 2002:a17:90b:5247:b0:3b0:a1af:e4fa with SMTP id 98e67ed59e1d1-3b8ea001e14mr206847a91.24.1797066038335;
        Sat, 12 Dec 2026 01:00:38 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90b9cb2sm4495919a91.0.2026.12.12.01.00.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:00:37 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: tj@kernel.org
Cc: hannes@cmpxchg.org,
	mkoutny@suse.com,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	oleg@redhat.com,
	zhanxusheng@xiaomi.com
Subject: Re: [PATCHSET cgroup/for-7.5] cgroup: Give processes their own cgroup membership
Date: Sat, 12 Dec 2026 17:00:33 +0800
Message-ID: <20261212090033.2034608-1-zhanxusheng1024@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212013028.2105011-1-tj@kernel.org>
References: <20261212013028.2105011-1-tj@kernel.org>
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

Hi Tejun,

I ran my tests from [1] and a few new ones on f7169534fa0c and on its
base 18bafb4ca447, in a 2-CPU guest with KASAN and lockdep.  The
process has an exited leader and two live threads, and one thread ID
is written to dst/cgroup.procs:

                                      base           series
  dst/cgroup.procs                    empty          lists it
  /proc/PID/cgroup                    src            dst
  OOM in dst                          no victim      killed
  OOM in dst, oom.group, another      only the       both
  process in dst                      other killed   killed
  OOM in src                          picks it       leaves it
  test_cgkill_exited_leader_migrated  fails 5/5      passes 5/5

Also with the series:

- When a non-leader thread execs after the move, the process is in
  dst before and after the exec.  Base has it there only after.
- In a threaded subtree, /proc/PID/cgroup shows the thread root and
  /proc/PID/task/TID/cgroup each thread's cgroup, as documented.
- With del/ delegated to uid 1000, uid 1000 can move such a process
  from del/x to del/y.  Base fails with EACCES.

test_core, test_freezer, test_pids and test_memcontrol match base.  A
150 second stress run of migrations, controller toggles, exec from
non-leader threads, cgroup.kill and reads of cgroup.procs and
/proc/*/cgroup gave no reports.

Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>

[1] https://lore.kernel.org/all/20261124033547.2373352-1-zhanxusheng1024@gmail.com/

Thanks,
Zhan Xusheng
