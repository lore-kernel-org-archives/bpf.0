Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881764;
	b=B84jtAalTfmfZVS1dT/fJGeRaC9Jn/PqgaSP1fFdGJ7rr3KENIqMxySlSRmUSymM6G3T
	 2VonL3X0wdknBg+OsrVIu6rrqmmVOq0SuJB79V81iYQy03oV5Cyz0NXsvw+C+RkEVbZ1H
	 JKxWS4gRgOdwIAgXcxWW8JhSwt7OrJ42PhjQDf6J019m7w4H/OJcvhvLWrlZUpNcQRDUh
	 1A1D2s3WB4Wy8FLy9gcZ8jVUAgC6zVohX7xryztjbxHW4MCB0QwTm9f5PQhBqpeX6LvqU
	 mQv8hVudrF+lC6NubVMKcjBq2njPV3O1d5pahD+7wZafBl0QpjWfKfD84DGmS3sm9ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DlyV7dZIybG7UoV+qsHG2VtZlETW/xXbkQ6D0VKJimo=;
	b=tBXnvFlyZy1z+9XBtmW1MrNreNOjXov5Y1JonxBY8rXH/ryWKptPAZn35VcUY/1TtW1B
	 PrGUQYqAZNgNYRCMrjHh57XbHQ0mcV/MMAk2WDVHZkbyGt1aUflhtZOdsxylj7oCzWyh0
	 jgnyaGKlw4t1M86UKHOXaG2aF2+/he/49jjsQcQgNugPW+svvTMW+Iver7KNy79qq5pNS
	 WLfMXx7AT4jUYSfB9zPwMniNyAstM3o80HraYunsTrkgB5qzTlKMWh/G30tNNoVdnVmH5
	 nQVwhrjn+rjrKZT9jcM3eOxThoFGpBCgFpW1rT5jsjpduiM3pNCkMS1HUmxPfmAZDyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UI29w9Sk;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E352B606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 05:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E352B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UI29w9Sk
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso3725124c88.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 21:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796881763; x=1797486563; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DlyV7dZIybG7UoV+qsHG2VtZlETW/xXbkQ6D0VKJimo=;
        b=UI29w9SkiynRiB3FqeI+/dB2DsR5hgPvh6c8ZHZQZAa3ju3GIB1VKXBH9G8ZSS9OFq
         QwjtlyEpqiufmsVX95tbiBf8xif0Y0yY8G6SOsZheEmkgRh2PtR1vDt2s8aiS6gnikZ+
         Xzm/IJ4Qi7+JC9PSJSGjV1DjStVxduE0bBPGHd6TBV/WymNNXiqrP6/G2Uh9kaJzqEVQ
         2Rm3pL7zAO/kBIBcKLgzxC2QRxmSeBdB7dXiD5nwhE8I+XhRhUYvJbm0c/kpPyzoxwgX
         l5A9Gu5xiUWshzd6U97/dZOpVS1yh97WzTcesQoWv8deQjwQZ276I5ml1AvHMypfGwMB
         XG2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881763; x=1797486563;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DlyV7dZIybG7UoV+qsHG2VtZlETW/xXbkQ6D0VKJimo=;
        b=Ws5NDRmpYHHAmRtJM5Iob/tUkQUoL9XiUWIIlrLD9GDzqbrVvLUHtgr0v5SxYPlBga
         zv8ChiakD3dWF5rWm5wWvEyBQx5lQNWvutbBOvKKU0cdc8KjY2qKsWO05qOEKQilkkEG
         SpAkEDA+U1627GyrOmth+9mtN9EgwsF88EbaOfZRSVp7qLDzFDpZk04JVaQCcYYuFAEV
         sjyuPaVcss4Y/r7ceNhFOFOEgyYrSUP8tZ2I1JOx1tBt3ZGhfMGjZ1hQGGTOHloch+Ve
         A4P6eYKGHuDzuswBv0GCboW29kYuqfcK6u59ETTpnkyLIbFa4kVMVaaLH0Fi+l9a52Vu
         UELw==
X-Gm-Message-State: APuU4Z8/B+Fd9nzWH+SzpxLRiz85jIOoN1wMpejQbMgmoPrhjcYrmX+Q
	+sloSaf/GnKDAcEPUiN9FfLwadsFQsW9c6kDwroSC5EWOpwbgRCJnSqMB9PGDnBHtHWBTg==
X-Gm-Gg: AZFdTZfA51BVV4OlJ57ra/ugQtG5IkGPHwoiHzJHAjQUUaLeCUEmMVQTr3ke785YM84
	HKLdbQFvA5yGeCbH+8Q65NKmtvrw3Nf3JtbqE03JtfcO0Ilqw2YIjlX2HCdRLfhTpRKt+bUv8ub
	ulFbi7nZ4E9B87ZbeNWM08bB/cPzzRuMDgw7qLuUorQAA3P6hKA2rj05NTlYgSLp2s06EDhLqV+
	jl8gZgjH3Fd7XUdxI/hsD8gGuaFo5MVTE002PQtoLOrTC8uph4G++SVBThsDv+O5dxCG97EIHbV
	C2p7HoFQ0rYWUGuitFnv4DDi141ZxoQ5vqalx6e8Hh29tIkJuksmrKWX+knqnIdFK60vzuosjkn
	uy9QZ7q1ldVckkm7BG3mv8zgCh/JBVaVD6hf4HrOEVulwESBV518uVJfj51yWz38CmKlgRhzxOx
	lpF1MzHj0CwcFueReT/IyRkESxegmMG+za0S7YZ0Wy45h6dJt18hATUnyBXh+8qQSgITNQDflKW
	NBFMWs2xAKWj7GK/3IDUjUrBhvMWv+TmdacNubET+fyJYSQgKG+p3QtM2m4hyMYqc/sGVuP4w6e
	fWP2eSP1kJOrp1yjrtiHJPNiFnxxMXaswXkZ3KxLZ3Yv8e11sWZojQTWWB9Gs2IedKQljSFgpxY
	=
X-Received: by 2002:a05:701a:cc91:20b0:15a:2b63:a0cb with SMTP id a92af1059eb24-1b5fe87166bmr4515764c88.13.1796881762921;
        Wed, 09 Dec 2026 21:49:22 -0800 (PST)
Received: from shun159.localdomain (softbank126147000098.bbtec.net. [126.147.0.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6a2b5bsm13558157c88.12.2026.12.09.21.49.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:49:22 -0800 (PST)
From: "Eishun KONDOH (shun159)" <dreamdiagnosis@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	paulmck@kernel.org,
	riel@surriel.com
Subject: [PATCH bpf 0/2] bpf: Report RCU-tasks quiescent states in percpu map alloc/free
Date: Thu, 10 Dec 2026 14:49:07 +0900
Message-ID: <20261210054909.2538182-1-dreamdiagnosis@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Creating or freeing a large per-CPU map runs a loop that allocates or
frees one per-CPU value per element and only calls cond_resched(). On
PREEMPTION kernels that does not report a Tasks-RCU quiescent state, so
the task (the BPF_MAP_CREATE caller, or the kworker running
bpf_map_free_deferred()) holds back RCU-tasks grace periods for the
whole loop. This is the same problem that commit 7f1e33230b7c ("bpf:
Report RCU-tasks quiescent states in do_check()") fixed in the
verifier.

Rik reported the same pattern for bpf_fd_array_map_clear() [1], and the
automated review of his patch pointed out that bpf_array_free_percpu()
has it too. This series covers the per-CPU alloc/free loops of arraymap
and hashtab. It does not touch bpf_fd_array_map_clear(), which Rik's
patch handles.

The same conversion has been merged for other long loops:
7f1e33230b7c (verifier), 85136bf22404 (htab batch ops), 3541a2b06ecd
(kmemleak) and 25f52e812168 (shrink_lruvec). In the kmemleak thread [3]
Paul wrote up alternatives in case this turns into whack-a-mole
(cond_resched() itself reporting the quiescent state, not holding
mutexes across synchronize_rcu_tasks(), ...), and said that this
should not get in the way of fixes for real problems. This series adds four call sites. If a
generic solution lands, they can go back to plain cond_resched().

Not holding mutexes across synchronize_rcu_tasks() would shorten the
chains of tasks that wait, but the grace period itself still does not
end until the loop finishes: trampoline images released with
call_rcu_tasks() pile up with no lock involved (the image counts
below). So the loops need to report quiescent states either way.

[1] https://lore.kernel.org/bpf/20260715215314.44423f47@fangorn/
[2] https://lore.kernel.org/bpf/9d444098-7c03-4163-af12-bd0a79a51443@paulmck-laptop/
[3] https://lore.kernel.org/20260720-kmemleak_rcu_task-v1-1-5b460ade777d@debian.org

Measurements
------------
bpf d14d00a5fea1, x86_64, defconfig + selftests/bpf config
(preempt=full), QEMU/KVM with 2 vCPUs. The same runs on bpf-next
a1cee05b9e57 gave the same results. A reproducer using raw bpf(2)
does:

 - create and close a 4M-entry percpu map in a loop (value_size 8)
 - attach/detach fexit (or fentry) on bpf_fentry_test1() in a loop,
   counting live bpf_trampoline_* ksyms every 100 ms
 - for the fentry case, toggle the function tracer of a tracefs
   instance and time "echo nop > current_tracer" (ftrace_shutdown() ->
   synchronize_rcu_tasks())

rcu_task_stall_timeout was 500 ms. 20 s per run:

                                     before            after
  percpu_array
    live trampoline images avg/max   328 / 636         60 / 100
    tracer disable avg/max           1.45 / 3.00 s     0.20 / 0.24 s
    fentry attach/detach in 20 s     57                314
    RCU-tasks stall reports          55                0
  percpu_hash
    live trampoline images avg/max   343 / 650         75 / 115
    tracer disable avg/max           1.64 / 2.88 s     0.20 / 0.25 s
    fentry attach/detach in 20 s     54                332
    RCU-tasks stall reports          52                0

With the attacher paused during each BPF_MAP_CREATE and the
measurement limited to 6 s after close(), so that only the deferred
free counts, the kworker was the holdout for every map before the
series (8 of 8 frees for each map type), the maximum number of live
images rose from about 130 to 189-225, and tracer disable took up to
0.84 s. After the series, the numbers stayed at the baseline: 0 stall
reports, 114-131 images, 0.22-0.25 s.

The time to create a map does not change (1.8-2.3 s for 4M entries
with the attacher paused, in both cases).

Not covered: htab_free_prealloced_fields() walks every element of a
preallocated htab in the same way, but only for maps whose values have
special fields (timers, kptrs, ...). It was not measured, so it is left
for a follow-up. Non-percpu hash and LRU hash maps (4M entries created
in 0.1 s) and the BPF_F_NO_PREALLOC hash path were not changed.

 kernel/bpf/arraymap.c | 4 ++--
 kernel/bpf/hashtab.c  | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

-- 
2.47.0
