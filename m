Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382590;
	b=h1oRAFiwsTG+0uLCpih7qCdRNaeRQcyIGATAYijPXwC40sJOoVR548k5EGP0Tyd77Mq3
	 KiiIUSIljMyvmaM9KnB7zyQBNtNEl23E3G/uOT/GfTU6hmnDn8WLca9+weo9NNkH9x3pV
	 3fksiXCWV42jij9V2IF8bWsNzJySxKTIg9ldOJYxurkyocll/f43PDs0NsrPspoAoC/fe
	 1KgixztZbpoOAXuybEJx4x1no15jpDQTmYs/DlSuULrX092Ikg1KU/SxmMeKkhm6q0g4f
	 uinO2eNVIYfyVMtjZ0hH1MtHr5RDnfk3SLd0d+s5ipuwDywlN/CHiY/J27+0E8Ex07g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=eWjAIEQ+7y3HBwLX58qCmqFpQe7z4bwITCU91orIrwY=;
	b=U+B61MrjTnLqC/UQkIs9nwo9el7ItE2G0VXHOH1WxKqwnIApeThCqy5d7UoboGz1MySb
	 HXK6nNXfK8Dsjcipx+z7ffXSmbTzZ11pYCxSABw6mX+cvpDSRnBAwJCmmrh+U0M5xP0il
	 NC0x2RNSSBAnpK410DEoD85iDlbRRRR8ck9uNhW/tcrKYyT4iBH1y437hDejL+YAUl2/a
	 rASdiH6QtqXSloPSWvariE9QYquJbxdgbd0Iku1y+I2sBaduyGBliXTgPrs/Jtojt8XED
	 kHTtPmYVPUvczcE/e4h5Vv8RFrVwbdVCbiz+W/dy1wK23IcHouIU75DxBXiEbF/DcJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lAPFyF2d;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32DB8606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 00:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32DB8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lAPFyF2d
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so1841748c88.1
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:56:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797382589; x=1797987389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eWjAIEQ+7y3HBwLX58qCmqFpQe7z4bwITCU91orIrwY=;
        b=lAPFyF2dwWFFkEN3GNTiIhc0kE4rj6jWsnwO+G41YIvZyt8qb9zxHMCz2kAe0d5tkD
         BHwOhEpxBB5ztWDJU6Hu6eWepelNkbFw4yQ8dpxWylOq4oC9FeTIlq6e+ONqApYK+2wd
         rqHNZ+8kOK4xhqeqQVoN5/lTdiMenblHV4pgmDLsvW83nPFyklYxxCSsQLhhD40Jt3Hn
         NStcA3GJhLz/WXFJ6tiOtqqyYLn3EjJju1lHLv4nJ6sTy8Z5h+9nAX826ZyoJqd3nADO
         gZfDCqEAHvXGoyA4VFjv/k5p+Sp38w+I1jXpVjHY+Y5dhmVmOnApUn5ZKdZasxMpo9KX
         12bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797382589; x=1797987389;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eWjAIEQ+7y3HBwLX58qCmqFpQe7z4bwITCU91orIrwY=;
        b=Wf2wAlqNaR3zzsdfayezAoZ10rzLrNEDvwZt1OQg5o4GJ1qA3TsanXlObivdiE/5cP
         urcEPgfsDcyZxclNM5Bo9FT1lPFxnmSMJ8EUxc2l26l7iI7b7MAwn6scIK8pF6h60NTy
         NIbrB95XK1MHdomvp9/z508cAiLrZm8toQmfVaUC58tmpswkM0aNBxhjyt1uDOnz9XNH
         kkpsOED40/27A5eGXyUhPkNjhWpmljUU6eWvS+pYnnRx5siBCL2eEYDThm0JMWCZIYb7
         PJLuu7m3Zk24wfsUdS3UpQRCFS6YbHL20qjO4eIbYzpklciFzL/4QH0En4DiKuJmE/da
         JyZg==
X-Gm-Message-State: AB4q+uFanAI4KFZ/uexK4y92dS3lMVdDuyRtLCfKlKpnxgiBNKtice+f
	2Hx74QzMNPGoEeYux5mgcdi5NOb3em3mN58OfvDtB6DXvQeDO0It4AOKrAO4W9DqrZA=
X-Gm-Gg: AZFdTZdl2fOX/+zWvCVF7MASsYwXUtM/7NdrB9NMt5bbGwy2JgMHG6CJl53Ukxgt5Qp
	VguoRfqmPezJBVVkryc/+GlN6l1hLAe+aHr7VrXMZqKl5efgBCClopUVVQM4mNMgpY0z+iuHHJ2
	Gem1/8uClkpTpXo8+WRxK4UkRYwLOV3rL7dFJCAgcR4d/ExZRY6BHYd4fsM3Q8w74dHFC2NfdaP
	HlqIkC0fUOh3UjdoWh9RU2yD2dHovmF4Sl6Ib42olvlth9/WCih/JZKokE8eTlIxjhd9MEyLtKm
	rdYNhAwc0N9x5dCZ2p9psUkbdeY46x7xm9cwr1s9/DFozsHiutHjCW6lIgE762iJqGcMGRvQKQO
	JTUK1lgwF10aEJvGHbQSXuOOGjblMRCdbbZTkRUqb41nnwmczg8eygmE9V5vVfaQgh1gyirSnM0
	qEKI8sdQGDRQ5rezvRair5WBwBVwKdGDMEs+sxFKcBFqjivKUC45uR9Kg5glSJYTWeSmn+TKVhf
	j+u3DL8kdKg0I1GPBLm2vbA6CMn92hU7OZXUcPTsEAZQyZad7n9S9PnMchSHaFnLndRLJyfTNnm
	Nf2T+Zqh3RfHGPD6pfI52BwxAii2lOwCTI+mo5VZtKIbXIdJ4Qq2RiFJP1qggUkk8lREj/ONcM3
	IpHHKyDyUdpZQmBZ19KTBp38ZE98XmWw=
X-Received: by 2002:a05:7023:d208:10b0:1a0:b8f5:872d with SMTP id a92af1059eb24-1b8e706b402mr560593c88.4.1797382588969;
        Tue, 15 Dec 2026 16:56:28 -0800 (PST)
Received: from ezingerman-fedora-PF4V722J.thefacebook.com ([2620:10d:c090:500::4:af50])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841f8cb3sm7160959c88.15.2026.12.15.16.56.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:56:28 -0800 (PST)
From: Eduard Zingerman <eddyz87@gmail.com>
To: bpf@vger.kernel.org,
	ast@kernel.org,
	andrii@kernel.org
Cc: daniel@iogearbox.net,
	kernel-team@fb.com,
	yonghong.song@linux.dev,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next] selftests/bpf: increase timeout for timed_may_goto/nested
Date: Tue, 15 Dec 2026 17:56:16 -0700
Message-ID: <20261216005616.1503668-1-eddyz87@gmail.com>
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

The test timed_may_goto/nested is flaky in BPF CI, e.g. see [1].
The main loop of the prog under test:

    ...
    nested = 1;
    while (can_loop) {
            bpf_clone_redirect(skb, 1, 0);
            if (bpf_ktime_get_ns() - t0 > 2 s)
                    break;
    }
    return 10;

The test expectation is for can_loop to expire and cancel the program.
The test fails on CI and local VM because execution takes the `break`
path instead.

may_goto reads the clock every 65535 trips, and the first read only
records the start time, so the earliest the cancellation can come is
after 2 * 65535 iterations. With a 2s timeout that means that
bpf_clone_redirect() takes at most ~15us. Timing observed on a local
VM is about 40-50us, leading to cancellation in 5-6s.

This commit bumps the timeout to 10s.

[1] https://github.com/kernel-patches/bpf/actions/runs/49465120384/job/152281053074

Fixes: 97a85c11e9ec ("selftests/bpf: Test may_goto state across calls and clobbers of %r11")

Signed-off-by: Eduard Zingerman <eddyz87@gmail.com>
---
 tools/testing/selftests/bpf/progs/timed_may_goto_user.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/bpf/progs/timed_may_goto_user.c b/tools/testing/selftests/bpf/progs/timed_may_goto_user.c
index 709c3a12ea40..ba6496e4afd0 100644
--- a/tools/testing/selftests/bpf/progs/timed_may_goto_user.c
+++ b/tools/testing/selftests/bpf/progs/timed_may_goto_user.c
@@ -258,7 +258,7 @@ int nests(struct __sk_buff *skb)
 	while (can_loop) {
 		bpf_clone_redirect(skb, 1, 0);
 		/* give up, so that the test fails and doesn't lock up */
-		if (bpf_ktime_get_ns() - t0 > 2000 * 1000 * 1000)
+		if (bpf_ktime_get_ns() - t0 > 10000ULL * 1000 * 1000)
 			break;
 	}
 	return 10;
-- 
2.56.1

