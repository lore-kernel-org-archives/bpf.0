Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447392;
	b=meXbVOLCP231BsqihUCVxqOKWZXOOS2J/piPExnR9WNIaXKiJ1GDvI8kOvtd4prv5D92
	 QU58bbXBeR5LQS2LGJ0JOWR1wuSby1PmiQeeiPf+VoM/JDAfirrR9vuhvN1mbXd4lwWw2
	 TVpPcX1x6V+gG48agH8aPOgyw+UIU4cJQHqyAPklZnKrbnyb3uKkmP7tn+QCcewox1dWP
	 wXTAZBFJLYp9thG1ybr36FCl9jhZnHjYrgS664FGAptUzuHbn9EwHUQY3YuGm3hJ5jZ3m
	 +q+H1S/1fbrBUbkD8a+ZgI+b28ZQosc3hTYeEQ7N5IIFmMYEBKFZpxrxCLGC1VSqi8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8/dzCf4Yq2AHHVDFcBnSC2kzcRJsRIaCgeFRBxOs/j4=;
	b=NPotqBH3FzCnEBC1oGFSazm4VPmOIYEwZkeCwPMzGb0BwwqguoDwTS5WnVlQ1FjjaUQm
	 v3rgHI4quDxDT68hfosGUy70W9LNz6N33TDgUAES6ct2jlV3nZ8i11QQcJpnZvsNhj47L
	 ra+Cd7w5J7q4H+fFRqvt2rZdq1Hq0SfPYRKKMDl0NVSJe0ZHdQhxHAwNnIxbNT4/GShyw
	 odVoM8tO+93sjolCu/nF98zkZp6IRIhcLFCjMAOzmfiDZoCy4lydP96KS3N2Mz6LypMig
	 tGQsFlzIou1UptvxPWlQMSv1LRdzgZUef4Lg4Z/Kr0Jki17CYB2ZtrMjHh7mp4IEfDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=I4dKt4dE;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E2A606A6B6
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 18:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8E2A606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=I4dKt4dE
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f49f3fe7fbso13386835ad.2
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 10:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797447391; x=1798052191; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8/dzCf4Yq2AHHVDFcBnSC2kzcRJsRIaCgeFRBxOs/j4=;
        b=I4dKt4dEDVVSr7hT2gMmIytvFvDcqYgNemIBexbaYGozP50gfgp+yj2y3NuVkcfquj
         eywQWjs+C7T1vkBM+D19oeecXF6BLWdDZ1aF6swmco05mJOspCsqQlTkKhUDdL7QlVKj
         80zQxLGokxzHu9nVcs5eHZ/mD9Z9oyMfp5dliBZDQQXoQAxN0cXRK3Rx/d11XsdksUhe
         4KQXFMoJPlBgZGYHo4OVhwZXgYo5zQsy9oxsM+W5BMbUf7I3ilGlxExuXxCnXHBO1B3j
         7TGpZ546Eb0VZTGjTCeTCl7cD4Uk9AHOe9AJ4Kvszl0jE/6szJ0QxBrgqMSlqnagoM17
         h1gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447391; x=1798052191;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8/dzCf4Yq2AHHVDFcBnSC2kzcRJsRIaCgeFRBxOs/j4=;
        b=vljj3+1BtgECq6pkl4/LHR4t9r7drXoETr5fkTJ7JgKEzTQ6D5DoKTPzCm9t5c7Axj
         3/glXllcPp+fywT+PlCL5f0xfli4KEYq3mQ3BmbZZc8iE8bbzJlpYeIKTXwmqIADnZu3
         f5PyXmncLCiI81UkYAWX/KHs6Q4gs4Zo1rmWizvqICEAgvDgY4X/7hoka3Mi6aP2xz0t
         3XKSKhC/StmURqVMOgQUpT+EQP5D9VBejuElku8gWVriOSdsW8o5VhnNve73ESuS3eLF
         1F+emz8fC8dk26ah3+csbg6owLtUFa326FAG4lLo7VgStP9skaEdVArDb/u/K6j8HpWg
         Lm4A==
X-Forwarded-Encrypted: i=1; AL+hErHrhLcYK3+joW5pBfjNGdDOgZEhCfHay7ecxaFzfvAosbpQs1iS75cT8wAPOuBHLfEePpo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfytnt8xRc0cfK0LyIwaKNHcLQo1VPx1t9qNl/8s/uBN3inLme
	AGUVkD+x5ulBnXKqHBuhuIYDZeBPHl3T0zyrOJ6+h8VbM+8SeYOdowWZhoTD3yW5UdA=
X-Gm-Gg: AZFdTZcVzU+atC+t/TLw+U6emPU6de9vJsLderP24IBGd3fbW83+JZUlt1plMuL1CAY
	T5vA8KP0V0knyLyDjsZuF+5oaY/QoYNkH79NVCm1nHHtI/S2AcKIBTEdlPzPtYuQqBtCIJBTUE8
	LsbQ3LOWpgg16RbDGHm7GQT5F2vajhzx8tUU6sPgPc6x3dmK9aR6/gAC4f1n0Jlv1A5sZTRvV1i
	Dt3wDGv9FywyqEuLFt1gi3r0O/0bH76aOEfN95jwm9LBAQn7P/mZNlBQmq3ys29iNqPFQPA3mlf
	hW3BnKwI64Bg9sRedi3sXBIej6aCKGmWSnNE0fy3YWx9kM31WuQaxxuXQBXJbWcAvlnWvHp9SvK
	wz4TpBhsPpg9sQ9T2DV6ive1hi38lqvIBhLAj8/kq/eHKGnhErG6XNK45mEYi46p2cnFh6Y8BtJ
	Qqv+5sucotEG6jml29cI5IazR+ZrI8wAnk0uGNGgf+go3HWd/37fK+FXqhxXuMClWxVQhUJSjFc
	GyyNZEx4ukilJXjIMQbncN5sGkhp9WO1lR8cSbAmWzoLKt82XvcuRsCycWNonOkushblJ8IfoTe
	s4Afno/7NQNsGvRZa0OiAsUOWhvtP/UTH1H4AaMSrJpOMt7SD8lbUSnUKgdAKyMIp/8STPLckiI
	DU1UWTdITWLVfhdZ5Cs+83L40NnJv2QcK7a8=
X-Received: by 2002:a17:903:468b:b0:2e8:1929:c8e4 with SMTP id d9443c01a7336-2f51ff11d8dmr33959285ad.60.1797447391189;
        Wed, 16 Dec 2026 10:56:31 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm53914515ad.39.2026.12.16.10.56.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:56:30 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: gsmecher@t0.technology,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH bpf 8/9] tsnep: free the frame copy when XSK zero-copy XDP_TX fails
Date: Wed, 16 Dec 2026 10:56:21 -0800
Message-ID: <20261216185622.5655-9-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216185622.5655-1-gsmecher@t0.technology>
References: <20261216185622.5655-1-gsmecher@t0.technology>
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

xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
and releases the original. If tsnep_xdp_xmit_frame_ring() then fails,
the copy is leaked. Free it.

Compile-tested only.

Fixes: 3fc2333933fd ("tsnep: Add XDP socket zero-copy RX support")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/engleder/tsnep_main.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/engleder/tsnep_main.c b/drivers/net/ethernet/engleder/tsnep_main.c
index 5db04e209dc6..4018999e3a18 100644
--- a/drivers/net/ethernet/engleder/tsnep_main.c
+++ b/drivers/net/ethernet/engleder/tsnep_main.c
@@ -755,6 +755,10 @@ static bool tsnep_xdp_xmit_back(struct tsnep_adapter *adapter,
 
 	__netif_tx_unlock(tx_nq);
 
+	/* With zero-copy, xdpf is a copy and the XSK buff is already released */
+	if (!xmit && zc)
+		xdp_return_frame(xdpf);
+
 	return xmit;
 }
 
-- 
2.47.3

