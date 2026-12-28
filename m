Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443212;
	b=lfu9Hw2fzOTMw+r8xTuBbvo2AGv+djirWAqomhDElI0dP1d4y13U2ZZO6HIpf8LlFzVk
	 bcFjzYQ0M0U9MoZ4JwvfPyJHeurbETdR3iaZDJc/BLEC3lP9i3SsMrYn2VWYEArOX4cLt
	 O1zO5sp3E5FbxK+H1OP0XU6cqbmULkKSmMOzk2BYXmzCQiZ2WgahWNNKijwnfEWFCFoZD
	 Qvg7F1WNN6/R+cxpyNAIX9CX03zhy0930x0ljhm4eGOM5Opz8f3RD1R0vHK1j7X8gDix6
	 JkE862XYDah6oqQ6Gobhn3nKIZ8+4iz8qIE04QJWBgtOtYQt4LllMio1XdmzIbzY2Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=V4nwiQMEr1g92Gq8l5JV7zuv0Y9RseoP+fLsj+JtU/k=;
	b=GwbKkRSPMekIJQ8wInEuMc/vZF4aTbDAHT1ucGDFuJUR7Zu/yO2tnmYElnTxkgkfZMO9
	 mN3WTsN7SMOFkpEh1Ytr59FGC0+LWqgekWnXwReB1xQvBPZpZZDV4YRbMTpADtKGsAJ5c
	 mpljHTbHxbcm4wY+jxopBrpxO02foX2QwPWv4DLcD4yUwO+GJBjp3B2UMARC6MN/iPQIa
	 PHyshfEmoHTW3nF8kYz6dydNlixC1h8eTKEpZjkxFkdBD4mBI4JnsXB1mPrHTT3c+2I0f
	 Hb4YMXneE6R6aL8kZgmr6We3u/kN8J6n+YCbu/eGjWwK65fEQFGA6YM8ScVg2P+kc3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RxykTovb;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AD82606A691
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 07:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AD82606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RxykTovb
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so45086105e9.1
        for <bpf@vger.kernel.org>; Sun, 27 Dec 2026 23:33:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798443210; x=1799048010; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V4nwiQMEr1g92Gq8l5JV7zuv0Y9RseoP+fLsj+JtU/k=;
        b=RxykTovbaSCObkKY8Th/M2sv6/QZLf+18m7tzOwQd8xo6Qj9fPJi/tp6o+apd6+4BI
         LKfisax2TA0JPs6UCDcqhgfucrRgf6ObuKLlg3heV9fz5ndqrnqyd7Xx6gCE/ndJW5b5
         afCwdOLIRq7Lvj9E+LrE+6IX5vfHQEA42CCjtqXzDciWrrYZIQxTuawpN3rHW/fN3dBy
         C9RsD83vRHD8wpiQZS0Xqy73lGothccKXbOwTyMMeEIPx7kLum+qx9qYsV40CexOwYvl
         oyNN69mBZMpT/USWE89whkKTqPYI0ACi4XczmXOHI7x0ZjNslUDOyRRKZ2wE2zGETeUX
         U2Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798443210; x=1799048010;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V4nwiQMEr1g92Gq8l5JV7zuv0Y9RseoP+fLsj+JtU/k=;
        b=zpVI6U6VcWnT01fijQo8robQm3Wl3iA9ycbNKfriqsEYmNURs/PJZTjh8dRfRHoV1T
         FwqqDD7Kth67LiN7+xFxmA1ZxJiE2FsTzoVyq7775GqbSY2VKTr8SOQa5T084Gkqq4r9
         YHFt+5nGW6VhWJdoOAkuCGy10UChpP0uBhvMImHNTcQaLgIXInZf+UMrGWNS57Alo+D4
         j7nhafCaaKPXcGaLE+US05n70LSV6/VM2W0w+UNed05r0SoFSLg9EF1arjhbQJJQlWk9
         5RE5pAiErrq/z14rO7ORhlg/+S2HCn0kMNacGiu58YDsObXVN+SBndyLDsKANOuLFmRb
         7c5A==
X-Forwarded-Encrypted: i=1; AL+hErF5Gl1BhI5VH4Jrb4bDBWdtsaNuaJCHXNbrnYaGyYRBxR7R+jkzlmbgBOS5PEvOq+VhZtA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFICiySfc+OOjLph5xsSL2mwUWTgMYcLE6lphioieTeIFEeslGq
	qm7BeSlN11zCd+QdkqyMp5tGupfdCcNc2zC3V0fJ4PKGMFj5YifoGTLnisgXZcYhaXA=
X-Gm-Gg: AZFdTZeNX4wqLyavz0CWPI/4ejoYkGkzqvYebDbZxySsih1rEk8EBTHzAIfFQwrsk0p
	CmoT1G/UsP/jLVmCYDsV3Y/WyeP5R6koYmVe1AEPRUEa41Bk43VUFvHJF+T1BKctDLQ68cnKxrZ
	VUkXNl15jczaYGPADDuM7htNVa6WCEska0G6EadGLPVOgl+xk/QxxEGxUq+EB/my+1RetH7EEY0
	NbTsm90nJC5FyQNPgsJ+DyhU9V/8xBZajC6BRj4nZH1h62WzheJ/tuCVfIOb62n7D7rel6lZ0/2
	R6SLGnQteP07E9NsDMFrSyS3RUNgg5kkvssVCPd4rSJGblW+kmOucvfTWAIWawOrnW+wePque6x
	3PQ9OImtyXPmR7tzwvw7nUS4skautW6Qkedp9ogHc9Yd3yBg6T/pKGdrhCUlKY9BGbsbIrEQKCI
	nIx5ln6ves3CGjGLMevAScjHBVjpY9ZY3A1IADFOZ91dVjW5lM7Mt83EsqlBqvvhbfOhkNuHOJw
	ZjRCtsTCd9fp5wzBmVT5H3jjo5pnTddcwegiTlpX2RSqK/6ky8ri9OJlUe6XQygvOukP4i9V8zh
	qguXexkBEvklw+ROPSZEAviJKKN+rrusFpYHVAG7fsMc4fG96jgjEFdrZ735jQaHYf2PvD2mAno
	3Up2sVRRgtKtHb4o/zL49don9+dUubMMX98C9iRXuKZgJHJO0WN8mFJqGbsyH01xl2OkEBIUytK
	OHfUO1RYAMhuUxWaimDwF1MDIdUdqGlNCIcStV4ZD+AYa4X32rC9PahnkJIwKZDmwbiEkkUEt4d
	A==
X-Received: by 2002:a05:600c:6287:b0:4bd:9759:e14 with SMTP id 5b1f17b1804b1-4bdcf85c5cdmr300124905e9.4.1798443210512;
        Sun, 27 Dec 2026 23:33:30 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-a031-d5f9-01fd-ca52.ipv6.o2.cz. [2a00:1028:8388:a84e:a031:d5f9:1fd:ca52])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm785160915e9.3.2026.12.27.23.33.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 23:33:30 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Tamir Duberstein <tamird@kernel.org>
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	STAR Labs SG <info@starlabs.sg>
Subject: Re: [PATCH 6.18 0/2] bpf: Fix missing zero extensions on pruned paths
Date: Mon, 28 Dec 2026 08:33:29 +0100
Message-ID: <20261228073329.52705-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215-bpf-zext-6-18-v1-0-d32a88172720@kernel.org>
References: <20261215-bpf-zext-6-18-v1-0-d32a88172720@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Dec 15, 2026 at 01:02:55PM -0500, Tamir Duberstein wrote:
> Please queue Daniel Borkmann's two verifier patches [1, 2] for 6.18.y.

This series also fixes wrong results on 32-bit MIPS.

On 6.18.68 in QEMU (Malta, big-endian), the JIT and interpreter
disagreed on 214 of 3465 random programs before this series.
With the series, they agreed on all 3465.

Both kernels included the MIPS JIT fixes from 7.4 and one more fix
I'll send separately.

Tested-by: Josef Schlehofer <pepe.schlehofer@gmail.com>

Thanks,
Josef
