Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832816;
	b=ZMi+iANl1oj5qPj0nJIyvhBm/cKwlVDeiT+wpIg0PZsYwDwO2EvKwA8p4omvysz2T7aB
	 myKjnCKeqyaU4fHNhTIVsOMqdnEggfzVTg3mfcdUn+WNPqQIbIOxUMTibEuL0TL32o37t
	 +1EVAyhM/jPqxvQILHjK0wUXKrNknuwgC0UxvZoSAihnBJORIYWrqLJODxOtRjoBfkeBT
	 iQiCWwm5J6qt3vO5jqlJJQB/308YF/ZyOWnGdNXWXdr6G7kkqW33M/1g6H6RaIXY7B1bM
	 /KuBeyGeNqGFEBbWX48OG8ThSp8MsaD0+ORw0wTF4FrwJ6nz+/oULyhb9Gs3Fi4brqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9KDC/GPyzuPMH/dR8w+KMP/qUE9KE4le/QS4t0JTARc=;
	b=PKarb51QRkqinS02NNf9UNtdKoXVwjeqkGXOzqs63rINBhHL1xrnbHVV8NNAk0Fl7Lnh
	 7mY4OYogymOAQ8n+KIRBpmBVs6j5IJ9aEiU9h6rRSvd+lX0/yg140MXzOjlCOUPdBTqhk
	 8ofK/4b0HN64OTlRmx/FGkYUKLaH3n8/zAFtV7fvN0hkAnyLHBk+sUmGBf8lGrfQqMrni
	 kKC463yQDweu/mLDPBBI3F+mL1lkPahEFw+a0CcMt2Ci+4DAnGGVb5Xp2hmyXJW9ISZhS
	 d7W7Xdeuds7+nQliEU6wza3QLoU5OQqX6HN3esU0QlDt/oE+MT/ii5yk4Y5zFPqZTZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zd4yw+bt;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC8B1606A68B
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 19:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC8B1606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zd4yw+bt
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c5c38122fbso5166423e87.0
        for <bpf@vger.kernel.org>; Fri, 01 Jan 2027 11:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832814; x=1799437614; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9KDC/GPyzuPMH/dR8w+KMP/qUE9KE4le/QS4t0JTARc=;
        b=zd4yw+btshAJnEMglMDUfnq0BnY8OMUlKfK2fB79lB5Xf7X7hh722+06NpnN/3ngdJ
         ZILllXDkG7Go+F/RZplTGny0/UuEEoLgY0EvR3L80OR8s6XxgBj+9iwjfeRSCUrNhbh3
         UNhBG0pq0YsTmRYuDBrfdLoQx1f6yijAQ6vT8thjOmmm3braE/fUehE+LtMrs8wQiJoa
         AvnAQSJp3vjofZ3i/53jB/Wr7sw5ydKax0Unm2Ph07/d1WG90UCU3d6W5RLKwzbjyuF3
         yMfp+HRrPbTTceKjZtGD0gTv1jIyBTiSoRLeF7Ei4rZqo4asCjU9cwtS0869DsufEUYE
         OPEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832814; x=1799437614;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9KDC/GPyzuPMH/dR8w+KMP/qUE9KE4le/QS4t0JTARc=;
        b=xlmJHDCr9LrxcwY8ewzAITx0RrHE/x/g+KqlkLRPxUaHowZNEA+EU+JYgdiVqHitNn
         jmtrCqb5oeIJLeVwOwDEaiPdhsqq35nu1WtLeJu8LobIBDpTAPAr0IRTHGz1fpsa5WxL
         6vVpXzayYqNboulV9hViViqq2X0JXjnCsp73fCWH96geBPXWWgQOBp1lI+fbFxV+dX26
         Q+IN+jJ3F/LuRR106EHUdDCRzULnjS1SGvbJI9wjBHsC+0lwTVR/DwHABw3kKpzs/FwN
         rqUkbqWMl4xVVbl4XhWcEX0xxeoNgsYvE7pRfSTsLdZywP/NWugHsQTa3rZufY9v1wZ7
         asMg==
X-Forwarded-Encrypted: i=1; AL+hErEWEbrcxYbnCwtlXIg/ekxOTIare4H2NgmDRudY77/zfYkS5dcXvqEudECy1FhYcjrOtF0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXGmKMO1Cb/8nTScNwDTgmG501KQRspAUNymTBEmWQvz/FnTct
	MbQPa6XRCoESOE3eQnKjbFhY8GEx1+DkHFZ1W0cdIZsn84gzWosn4Opl
X-Gm-Gg: AZFdTZfjHSboKhq3DcoBojxd+2kVv0gponJRw2AXE8lmXCaJTqQeh8PlTFGh+Mx85IV
	LgiHSYja46o7HRoezyZNDGpA+8ExlZAuKb84p8HwxMZn1OhlQQLbkl8zdUbuO4r6O2yhPME4vH9
	zt0uAxE0f+V6+BTse8so4qOd3fYAM+Vbd8fH365INDWy8bU2KUC3nHD8Tn4K7vndLJVLCOUC5Ng
	t7zkKUOuldjxk+ZG0ZwomA1bYt19c0MAtuypbDWHNEe3lfUbfTzVFkc5CgLxcw7tr1ZGxaoVq4Z
	Quvje8H536FKLwhtiuLvxICTGNZ7x37xv6MdX7TihVPMWDnRRqg43mYBrhuRQUFywohbjJvIx22
	TkEL+eXpXEPtRsnoq+BzaIdjVjgUfKemeAkmnKahu+izRSc74kkQRoc3Uhcs53YozvaTBEhN6cg
	urOyykDMikg60KwbgFi0eWG+qLu2VDdqzcNc0UvUOzArAZdhnO+xKMo1u58YaciNvGpvOKFHoU8
	4T/OeCvJzeQvtMFi0cURAW6NKY44LGcQYzysfhoQE7+zgjvNSxkdIpwjH2Q3irhPxEHyfaKC0pI
	/tUHMp/O4UTC96ghFPDCV7pADBa1ODftwP/vtgnRYlOGQnsP3H/M8OSJqX96WZc1LyNs7WZ3zKX
	IabYLzMi+kbXnjcFDhA1HD10peKW3POEc2R0Tmt12LZ87sGvJ1XRMMfLXhMHSXRUGAyE=
X-Received: by 2002:a05:6512:61ac:b0:5c3:1d67:4091 with SMTP id 2adb3069b0e04-5c5a3d075f0mr7309607e87.29.1798832813670;
        Fri, 01 Jan 2027 11:46:53 -0800 (PST)
Received: from laptop.tail250202.ts.net ([2a03:ec00:b98a:f004:775e:56ca:ded0:5997])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c7785fcf61sm634446e87.56.2027.01.01.11.46.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:46:53 -0800 (PST)
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	jasowangio@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mst@redhat.com,
	eperezma@redhat.com,
	horms@kernel.org,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: [RFC PATCH net-next 2/8] net: add NETDEV_XSK_POOL_DISABLE notification
Date: Fri,  1 Jan 2027 21:45:32 +0200
Message-ID: <20270101194538.934666-3-janislacis06@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101194538.934666-1-janislacis06@gmail.com>
References: <20270101194538.934666-1-janislacis06@gmail.com>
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

Consumers of driver's (tun in this case) XSK descriptors (vhost for
example) can retain references to them outside of the driver's own
queues. These references need to be removed before the pool itself
can be removed.

Add a NETDEV_XSK_POOL_DISABLE notification that will notify consumers
that pool is being torn down.

Signed-off-by: Janis Edvarts Lacis <janislacis06@gmail.com>
---
 include/linux/netdevice.h | 1 +
 net/core/dev.c            | 2 +-
 net/core/lock_debug.c     | 1 +
 3 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index eb88ffa82033..7db4be61e3d3 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -3303,6 +3303,7 @@ enum netdev_cmd {
 	NETDEV_OFFLOAD_XSTATS_REPORT_USED,
 	NETDEV_OFFLOAD_XSTATS_REPORT_DELTA,
 	NETDEV_XDP_FEAT_CHANGE,
+	NETDEV_XSK_POOL_DISABLE,
 };
 const char *netdev_cmd_to_name(enum netdev_cmd cmd);
 
diff --git a/net/core/dev.c b/net/core/dev.c
index 9d08c3a33600..cde80cda62d2 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -1938,7 +1938,7 @@ const char *netdev_cmd_to_name(enum netdev_cmd cmd)
 	N(SVLAN_FILTER_PUSH_INFO) N(SVLAN_FILTER_DROP_INFO)
 	N(PRE_CHANGEADDR) N(OFFLOAD_XSTATS_ENABLE) N(OFFLOAD_XSTATS_DISABLE)
 	N(OFFLOAD_XSTATS_REPORT_USED) N(OFFLOAD_XSTATS_REPORT_DELTA)
-	N(XDP_FEAT_CHANGE)
+	N(XDP_FEAT_CHANGE) N(XSK_POOL_DISABLE)
 	}
 #undef N
 	return "UNKNOWN_NETDEV_EVENT";
diff --git a/net/core/lock_debug.c b/net/core/lock_debug.c
index abc4c00728b1..eff647e23904 100644
--- a/net/core/lock_debug.c
+++ b/net/core/lock_debug.c
@@ -61,6 +61,7 @@ int netdev_debug_event(struct notifier_block *nb, unsigned long event,
 	case NETDEV_OFFLOAD_XSTATS_DISABLE:
 	case NETDEV_OFFLOAD_XSTATS_REPORT_USED:
 	case NETDEV_OFFLOAD_XSTATS_REPORT_DELTA:
+	case NETDEV_XSK_POOL_DISABLE:
 		ASSERT_RTNL();
 		break;
 
-- 
2.43.0

