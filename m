Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796704023;
	b=Faa6i9AnMLgx3h0ssKIdJUFOxdvd8YQRxUZ9dhNhYmUG3yWSV4qpslFGz8B9IdmGbS+U
	 4Fj0wdSFNxkI3pgmzxSK1koIynEsCP9S4DPtPVIAQU3Prl/VJSL+tnVZaRB3WL9Ffq4Xl
	 WIpPuc+vfAFW7UKC4rKQAFik9FjG7WljfR0FlAYUQE61wxntOhKI/4kGUfl8cZYQWrVaN
	 1B0ZFoXLmAXIWXwUN+Occ9dxIL8g6hWdWT2NNMt+nGB5qoEN7Set4i2Oj7f0yHBmPJ0I9
	 hPr2DfsLCv5+/g0YLJnxwm/ud0wfxlHxUQwZ1ubv39CGCZuRTsU9EFd6Uc1UyQ7K+7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796704023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=fzN0apKCcqu4qVMUd74JYnClO4+zKTvupYEitSa821Q=;
	b=dAdZEbz0jpVnSCfFcASKiI4ULrOhVmetvWcj+PP4z6ETP9mkRoJmbGPWKcNqAFcHwf95
	 wQzf+7xLQjovlv/x90aft8oIix4OqZHxuOBY1IWcFS5U27OiDMAauu5Gf+5GXrlALtVe4
	 cnYUg+YhhTL3xcR09/m2WnMXe3+1RXqY7zjM5Yb2JySLDwZZ4ATUQn4g4gLTo/XHB92v6
	 2YuqHuojkM3j2mYNpnK8OCt2NuHU1clyQRLaPLR1lgce7IDD7Xous66DHWBaZdSxkrUTi
	 YjWtI2j+Xszpfk9PLqbpYEqsaElvmlqPzHt+6Ap3t1oyjFVCgvUVAF65yIiZGdogZBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Jvr3P9W;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AC0F606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 04:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AC0F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Jvr3P9W
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cc758830601so2824215a12.2
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 20:27:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796704022; x=1797308822; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fzN0apKCcqu4qVMUd74JYnClO4+zKTvupYEitSa821Q=;
        b=0Jvr3P9WuRVNTP3eOu8ueLs7cyk6vhzLXW71m5yzcczbmcZGfyhSs56l3tmAEmPcjX
         q+2xO/V71ShiQKsB1gP9Hn1fwJELYslEl+s5Shpz51hs0PfnWzoneaefSGJG/Jhin7Da
         oDMMwtBTE6Q1bNG+fPHhenkDErEwU+y8DVmxPgcPZjUudLAOCN5tKHRR/vYZcvZKUwgs
         p5+Qu/wD1JG1QsON4qHPwaxHXX0ZMRAb5XT3DlVOHoLa7PnI5MHyMTjtl8dfmjFogL0z
         i51XTo78xaP/OHbriImVhMie40d6B2sQEAFwmiJp0MUwIR62qcfio3l5EGb6VvWF6jYE
         3hRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796704022; x=1797308822;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fzN0apKCcqu4qVMUd74JYnClO4+zKTvupYEitSa821Q=;
        b=Wsxa79eLghg9bBYWDXBqJqX2+swPk4CIFXvR2Lmxykx4DMhQ5hHzIYs6SKJKwuvKLN
         s6vbrOGKIk95ajVXpXWChVwj/6i4kM64DAq3u5leQmKCPbn4wBIUFIv/jRHdJTD1K/uo
         XoIwQlekRtLA49xFiqnkN+HiW2MFKqq4TB0xDeuClWrKeysnrImROmA3lb7IpvmNWN0G
         Zqais5yll/IzBuxJaP3br86jmJEv7duG2kxiVQRUPZ+um4ZQmy4Iwo5UHu5AKUDyubNM
         z//u0bWoVqdxyFIIpk3mLN94SvITK5PVp9AFLANQrXDjAbFL+eqB4gbQTYYupSxS7D1W
         +yJg==
X-Forwarded-Encrypted: i=1; AL+hErGKL4lyzfAY3pa7KhASFdiyxtKDPrc1Y6FrVPwI/rUObODbGJgp3t2j3qH8lfTKsBBP9BI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VB/HPD1DSSqrd58ERaypE6bdOPs+alneZw5ESKh01VwCBpAYG
	wFb1JJuxyEYGS1WZYSwweLfcybP6ML92UcfFanXVpU4CWPubj8yKHMu5
X-Gm-Gg: AZFdTZeVGtY+5Ct+yHhFcac8QYju7KcxHhlZ4m/2k0iHVArbDG69QLTjaC1o+DGS2i3
	ADplAhJZQiyCH28DcHOrQ/i2clvg8vU+WLWznhR3cX+yCH5I4ZmZxKsn1uaoL6TaVIZYeBbk0Io
	O9wn7WCoGwTKK4OiuCAd56h7Sep0EIAL67RVXItZDKKPQ4Ym/Ra2OmTzsfl9AD/kLXGsWbtuGJ8
	InhIDBD4cTx0V36vxJNWMFlgKl97302z0vAtg2U0NEKVqmFroogoqdTN0ycqDCCyUipyz8lMSYZ
	SgwgJKbvatJQS+vtlyYYoh5J0S2XlLBLbZzwnQ7v0tiVZiTRrhjRHqt3ibMsWjkys1Jy0GHuIVE
	d8SWlQWwgncsyQ7s0TglibT/CBOqwMkybiuiIx/YPb2Pe+u7RqnLlvsJ1iXU0TWz8O0VegQjBZP
	JBw+GZt2WB+kmQWRJbOz3vv3KPVUuggljHGrpSbNp0EObZlmEt/OWRIqVY/oMHf6X13qm19DNZW
	UiHno/DXLmDla7bGNeaSut7sU7vRRnhHdiGMS2zc4WYDfFTEcmvqeKwz3xT8M3h2jH1aKqONxVJ
	1E6waEnpkymP1TOxmBY3JMSLMyWBUSBNZlmGgrTeKogNXyiR7ojTEEHsW61+nlpzwUjTsJNhzpo
	QKPIkN5PeW2pwTQzkBT4I70i9JnsHR5iY/w==
X-Received: by 2002:a05:6a20:1602:b0:3ff:f20b:d2ec with SMTP id adf61e73a8af0-41562918859mr14101418637.52.1796704022416;
        Mon, 07 Dec 2026 20:27:02 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237fd92dsm6015591a12.27.2026.12.07.20.27.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 20:27:02 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 04:27:01 +0000
Message-Id: <DNF2F4V1NWO3.2LVA9VO3C359N@gmail.com>
Cc: <andrii@kernel.org>, <eddyz87@gmail.com>, <memxor@gmail.com>,
 <daniel@iogearbox.net>
Subject: Re: [PATCH bpf v1] bpf: Deny tracing RCU read helpers
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Emil Tsalapatis" <emil@etsalapatis.com>, <bpf@vger.kernel.org>
In-Reply-To: <20261207191339.4929-1-emil@etsalapatis.com>
References: <20261207191339.4929-1-emil@etsalapatis.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 07, 2026 at 11:13 AM Emil Tsalapatis <emil@etsalapatis.com> wrote:
> With CONFIG_PREEMPT_RCU disabled, the compiler can emit out-of-line
> copies of __rcu_read_lock() and __rcu_read_unlock() that the verifier
> allows as tracing targets, risking recursive trampoline entry.

I don't think we need this patch.
'inline' implies notrace, so these copies have no fentry nop.
The prog loads, but the attach fails with -EBUSY on x86.

Song's series drops notrace from 'inline', but it marks these two:
https://lore.kernel.org/all/20261201042201.3199928-5-song@kernel.org/

tracing_failure/tracing_deny can fail on such kernels.
It expects a load error whenever __rcu_read_lock is in BTF.
Is that how you found it ?

If it was a selftest, then fix it like this:

diff --git a/tools/testing/selftests/bpf/prog_tests/tracing_failure.c b/tools/testing/selftests/bpf/prog_tests/tracing_failure.c
index eb58591..be5ced9 100644
--- a/tools/testing/selftests/bpf/prog_tests/tracing_failure.c
+++ b/tools/testing/selftests/bpf/prog_tests/tracing_failure.c
@@ -57,17 +57,8 @@ out:
 
 static void test_tracing_deny(void)
 {
-	int btf_id;
-
-	/* __rcu_read_lock depends on CONFIG_PREEMPT_RCU */
-	btf_id = libbpf_find_vmlinux_btf_id("__rcu_read_lock", BPF_TRACE_FENTRY);
-	if (btf_id <= 0) {
-		test__skip();
-		return;
-	}
-
 	test_tracing_fail_prog("tracing_deny",
-			       "Attaching tracing programs to function '__rcu_read_lock' is rejected.");
+			       "Attaching tracing programs to function 'migrate_disable' is rejected.");
 }
 
 static void test_fexit_noreturns(void)
diff --git a/tools/testing/selftests/bpf/progs/tracing_failure.c b/tools/testing/selftests/bpf/progs/tracing_failure.c
index f7a0957..a686a42 100644
--- a/tools/testing/selftests/bpf/progs/tracing_failure.c
+++ b/tools/testing/selftests/bpf/progs/tracing_failure.c
@@ -19,7 +19,7 @@ int BPF_PROG(test_spin_unlock, struct bpf_spin_lock *lock)
 	return 0;
 }
 
-SEC("?fentry/__rcu_read_lock")
+SEC("?fentry/migrate_disable")
 int BPF_PROG(tracing_deny)
 {
 	return 0;

pw-bot: cr
