Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109153;
	b=jym/dvrl+fUlu79j2M2WBAfDv135MnD7VdsQUpiZIhiWPft0FEPrMFKimwlu7DY/s8oW
	 ZeceZD3bxbCQbgi94Yul1+pd3dRXdsJ4KfNlkR3G5cw6Cr64pT5i9Xzic10cKURpBu7PB
	 DQWe+CkmhAf2SxRhkzoveAlyn5U8+d1YnW2NNxZlmbA/V5GG1g35qxlZOC9Yh2suJyEvo
	 dyGmRsc0kXEojlw945GaYUKu5KP7bvsnKiU+w3ldyhVGqsl0ruZoh3NT6IeM73D0FfaUC
	 uTxvMmCybBk63ITfiPUYh2KkChVuYaaV+2R59RXTMncKQJvYxa9Ma785r33TML3bj5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SCkeh/4SofD8/HNEqXbmQ4GFyT9+MwRxZtwqeib/gbU=;
	b=2v+ZFrD5Ndp7PXOozpUY8T0DL7k+TIPjiE+CmP5374vDpuyNK3zyf4bLfsf9FVWYsYq7
	 HJWY3XYBJ5u/sY7tSdH2XRLSH8gBcdAMRldNuH/0qZokLTdTN/8/d6HuLgrW9AHUe2LPZ
	 wULPUvxdGt7A4xF4KFKlaPmA9Cyt/smAmbrxZgq39teaU0/nM6QUniVbrVQDx/dcA8Hgg
	 i66BxZlv1Ottxf72WAAu8CgofNBp0xXS/ldzTcuAhfkS54hbLxQBCSdiSrLVofpEtDWMu
	 NSOL6sqqeNufhaZveLu5M8Md3vVF/NLu3RwWdhlbQfHWav7k8WoqJN3r6+lOZNQjl9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aVDxuzOi;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC24D606A6A1
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 07:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC24D606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aVDxuzOi
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b896db8f9bso1144092a12.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 23:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796109147; x=1796713947; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SCkeh/4SofD8/HNEqXbmQ4GFyT9+MwRxZtwqeib/gbU=;
        b=aVDxuzOirOl7Ke3QEqoFrdkd/IBIOPmXygCr1TmZhiFa7QB8inlZb+ZjCwVHgTPmmt
         p4oqG0ytIj3sWhoQVcX+EFoYeYg1FrarbpcG++Tu/RQgTRjWQ0uP2FZ24DGXgc/tOznL
         sRDGOy+4Qkr1cygeokDG5kY6i8BDrLCnrI3iBiy32gjzVskuXRmutQQZ21ivvRmmTaJL
         OJut58OsuNp2/78XH1APl30FMgXp3gQMBDYazImUej7R/taWeA3UaKVD/cRpvZplfcIs
         9lKAf0jiIqxEZwZShWlSZu3VnjvfpVuA1kJDprrMhJAJ+WkI0HIk+hUF7Bs+eWPYOCKx
         4G0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109147; x=1796713947;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SCkeh/4SofD8/HNEqXbmQ4GFyT9+MwRxZtwqeib/gbU=;
        b=JB2horLFJxq9YVHl/K2EP51vtMJwkX4yDFLDurgBwWgP02iIMKk086lhTeWOFyV8Vs
         HYlaMXgNiRNwAkkcNCH04i//eoylp4qO7YiDvDCAFIMNj5KPnfR+824/KxntBVOD7o6c
         GSn/AELY3UmEU3QV/Z6MOY+OWotF7uHLo4oSQhi3alL2kgVcMAfa+Bj9TQAU1S+bJ5ZD
         SfPnf/CXbs02IFPJotU4fxwor1mMBBKJcDGj0rtUE5V48EHlUF3SH7Rsfx+4gMTT77K5
         4fbQjdamq17iuXkLxIDDZdFkDgk/M4REpyBQ/yLrog3pfVXwml5LKZlTujSwgjsEKh9f
         rdAw==
X-Forwarded-Encrypted: i=1; AL+hErGW7T7DW0kMl7HsFdxgDS6rbJj0AN06XlBjhdvqajqaGTceP6RSTEcF+FGiDQ0aJtFoApA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DU7PvNhYLhd6lrZDA7ZZnkQ1cnuEpG9So822oBqykSsGtAh9i
	GU2Sa60TUu3Kj+OFvsOIt9ieXHEny04SrPwXZEVhEbz3RIk0qGVAlvKA
X-Gm-Gg: AZFdTZeVz3iMCQlAqT3o6Ea2UDxXLLf8+Av7fF92UIWKavjtV4iFvthtlYfknxo+Rvz
	FXbVKgnWMGY3KZzWxSRjp6FqHS4eGRLETt5GyoSXtFo3vrplqME9XxvUiIAuAUu16+rxzlYzGsN
	69Chiej+/X80gPjTV5+5nYzeoojUo+omjaIjY85WtzYuUd61HuhXtFW7QCWyyRWYp6q0xKzlfgE
	ZBZu+qYKS/PHE+T8wJj2N8M3bji7rOCsqzoDR9H7rU3aYpsZequyQC5SawgGD5LvBgs44AVWVtz
	EzbubA3fW3joQKRXjDRqnCYBCxETCn5RM7Ii6JW/a8fO87LJ+p8PNQBSKyyD9+6AT/TXzwIRVYW
	23vYoT+l/zXBzR2ATKC0a98q00UKhbifqqLIqmfRJU75Xvuvx3dkl0Z0jIee22pLpDAhHVgL/Rz
	jk1rm2DQFIbBWq0LUxwmA68ECRz2/H20G2qk+wLO4+PGEzRkNo3+9//p9vac7c8gd4qqDq5diXh
	v5CqaodZl2VMcVDxCLCjZ/DxBqDAdHT4qbKqaUMF0N8juCTKmxLkmFqTl8nvqma6jjfWWWGqGbq
	N1Q08haLQ5hf3v7Uy1E0DduciNo9bDfCbNPwEAyX2Wq8NAarlaqyxGdiPi7d2XlPcFxx4ru3
X-Received: by 2002:a17:906:26c5:b0:c51:3b84:6fb8 with SMTP id a640c23a62f3a-c513b84886cmr2562803966b.4.1796109146531;
        Mon, 30 Nov 2026 23:12:26 -0800 (PST)
Received: from Nuel20.localdomain ([105.117.39.242])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef91efsm593366066b.14.2026.11.30.23.12.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:12:25 -0800 (PST)
From: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
To: tianyi@cloudflare.com,
	hangbin.liu@linux.dev
Cc: willemb@google.com,
	kuba@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	skhan@linuxfoundation.org,
	kernel-team@cloudflare.com,
	tianyi.gao@linux.dev,
	Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>,
	Hangbin Liu <liuhangbin@kylinos.cn>
Subject: [PATCH net-next v8 1/2] selftests: net: veth: derive invalid-tx test value from kernel max
Date: Tue,  1 Dec 2026 08:12:05 +0100
Message-ID: <20261201071206.7311-2-emmaonana18@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201071206.7311-1-emmaonana18@gmail.com>
References: <20261201071206.7311-1-emmaonana18@gmail.com>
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

The "setting invalid channels nr" check treats CPUS+1 (CPUS=`nproc`)
as an invalid tx count, but the kernel allows up to max_tx, for veth
that is num_possible_cpus(). On hosts where nproc < num_possible_cpus
(taskset/cpuset confinement, QEMU maxcpus slots, hotplug firmware),
the ethtool -L call succeeds and chk_channels() reports a false
failure. With failure propagation fixed, this fails the whole script.

Query the kernel-reported maximum with ethtool -l (the same parsing
idiom chk_channels() uses, first match) and attempt max+1, which is
invalid on every host.

Reviewed-by: Tianyi Gao <tianyi@cloudflare.com>
Tested-by: Tianyi Gao <tianyi@cloudflare.com>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Signed-off-by: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
---
 tools/testing/selftests/net/veth.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/net/veth.sh b/tools/testing/selftests/net/veth.sh
index 9496b599d722c..bd0d19c49b7cd 100755
--- a/tools/testing/selftests/net/veth.sh
+++ b/tools/testing/selftests/net/veth.sh
@@ -569,7 +569,9 @@ fi
 ip netns exec $NS_DST ethtool -L veth$DST combined 2 2>/dev/null
 chk_channels "bad setting: combined channels" $DST $CUR_RX $CUR_TX
 
-ip netns exec $NS_DST ethtool -L veth$DST tx $((CPUS + 1)) 2>/dev/null
+MAX_TX=`ip netns exec $NS_DST ethtool -l veth$DST |\
+	grep TX: | head -n 1 | awk '{print $2}'`
+ip netns exec $NS_DST ethtool -L veth$DST tx $((MAX_TX + 1)) 2>/dev/null
 chk_channels "setting invalid channels nr" $DST $CUR_RX $CUR_TX
 
 if [ $CPUS -gt 1 ]; then
-- 
2.43.0

