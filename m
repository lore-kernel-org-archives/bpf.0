Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366275;
	b=IHTmEtnA8zRYfuv3OQ48Pgyl3TgISf4PNW9Q/NIf6lvd8xAltfFM/7vL217LJEcL6qOi
	 LGx8GZ/jEUrJtOzTT3QJCPBKZIQU7rVBEevBjWTp3h4/+6AGT+RCkmO3hj/y4AwuKUm5O
	 F882thbkvoL7TzRtqSCpjddn3gNPPC9RW0eq7wn2t4O62jZ0atDmx2cWiqIu9CJsW+qd3
	 +Gly0pphBR/P+PUGZL6qniGwu3kmXJHcZjEBUXs0Xkgre1aUCmcY1FQE0ROrcUwxr47Jg
	 aXX8ZfxHmh3eQau2ziD6N5W8FbNRaJqIb72NvZqb5GiroMAMJSd+gTOJO8uXQDkJbkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O8oeaXqixI3W8QVM4QRALIXJus9pIvAoywAcNItvTAs=;
	b=JjKGhSv6rJly+QZ1ARKFEUUG8YO2A/+OGmkdnmgJ3Bg145wC92ZpSGX7MrLA/pMItZJt
	 mCLr0s5W26Jyer4LBIQPdsHUVOcX4JL+aGfoKhBdDRLp7menkdam09YwtnfjhxEYbzP1F
	 Fj2RVH9GOvGDbRoKsl0Az+nI2WA7aBnSdIhM5JXjJP7B7ZxLjbkbF8IgQfXzRISL47Qml
	 RalzREQb46DYwz5V0UCNtNvZo2ldj4WwVtGxC+tYs+6u4v6891X7Mj7jTTkClBAAQ6GoC
	 ZTm5TBtG68NaKYGexOWFSLLwbgRWNFy0qGSzAFWLt0z82sf5fa5fBqR8UqBj149TWCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E20mWrDH;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F34606A33E
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 06:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67F34606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E20mWrDH
Received: by mail-pj2-f4.google.com with SMTP id d9443c01a7336-2f066a193bbso3819795ad.0
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 22:37:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796366275; x=1796971075; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O8oeaXqixI3W8QVM4QRALIXJus9pIvAoywAcNItvTAs=;
        b=E20mWrDH4dIUSOwLnjHA2no31qLrhFXiwP+/k/EKv2vAmHVbdszTTMx4BeM/D5PW+4
         /2jTwEMk0hRjxS9/WP5izpCbOqVPV3YwdRIwuazIgufTbCDcBJ562KPZwiEsGYxlmvq0
         FNDTOx6DdOY72f1bDyo+gnW8NledFsMg+0Kv9wx/2PTudvqtr109/rbkIqntqFifumMS
         Fg/zleq69T+jITY69Ofyt5GfN/Ac7qmXKZqzFMylbj5a2/5ESziRc3Ade7EAtXJ+oCYc
         rBi5G3mn+OhbHgxxxmKUCQqUIbcSrPfhy9IM4X2K9haUsW+1Euss1oKyzeycFxaUu3Mm
         D+Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796366275; x=1796971075;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O8oeaXqixI3W8QVM4QRALIXJus9pIvAoywAcNItvTAs=;
        b=FO9qtZZ8O8MvU7tn1RwxQZ5nr5syeb5Pv9NhAwJUONaGd/Cqr3n0J/D1zxKBD2kS9A
         JUaFXhu2TLjVzVEYe/wkXbjFmOvq2gN7UDX6Ms4Vg2zU0IcnHV2e6pJuHasgzoXReeKp
         I5buIm/rLHx1YN78j9dWgCABK/yeMK6pgDluoyQeMR70WHw5JAEp2vkptjvhKF+fAtIX
         chgFMF+KQ8SoeKvXtNPCGGyMqHJnVv4Rgd5as+hGre0TIZXOotlW/2EqqQph1ifT5nMM
         A8pCR5IdewUzxbj2pV8Es7DJHlDYwhkaVVdoomOT2D0ltsrykTslqzudjEleBg1iSkQn
         3OnQ==
X-Forwarded-Encrypted: i=1; AL+hErF+gudpA/vJlancaFoCHw3jUUqKkJ5Geythj82rM3o/dUlt9D7ThXmkX17A+VpUCM/HnA4=@vger.kernel.org
X-Gm-Message-State: APuU4Z91uzs9wCoyUdtxee6aVSymA3LbNv8EjlwnORiApGhahYzHmFhE
	KCc5TD2lf2lLbcJxaMbgD3OJW8q/mtG2TwrsQoyHq/rrcqf2B/3NVTnZ
X-Gm-Gg: AZFdTZd2/sOetPlI8TNtqOzmozoywoBQcF4fnLbn++l5DwelbTmCXbKhaMSFGuPyVpc
	FVoDgDKWm27O2GO6FjM8CVWjZUW1jhBUvrHJU5FwEp3GilNukTi4Yi88TjyvnbHvTQgioMWh9kP
	INEVo0E6a66ZqzQom6DsyxjoK7Gb6g7UFJ1PQM6XD4O+jJjlJJFEzyBqUbmlfe6fAF47n2ZZDfX
	kTV4w4UVl4rOL0w4MFkXGcChiqdvvFrRGnDpOoZ18SBhdcMXF2yJwNevbvEcdnSZcKcyrSwDb0I
	XHqLgEBEd+++h2rrmwbSFfAHP5/ZDp/oNmwsJMOfe+0acQPbdWMZ/kbqRA5qE8pc56Db3Qx5cfd
	6LUbHTwScE4MRkNIgbJSvdGC2JWiz19TpVyC4b2HZ/saYHbRRAGPyOpmG8hNSsVdM1FQnzbJdAs
	uDmxkbDHd//yS7wgT05nh5b8kXLqXjD4hxdv6OH0wDju8ltbh8mH3UCzm7vI/IRIqP2wJW5TsoS
	ktssASIRBwFXkpV0EkhojkZr4FK6tY+zPwyqlnBEB3VZLQfxTTeiw3NtZRSGCH7SoW5g5aYJQMP
	K4BCwU/V7A0j9b+0F1aLPdfBZFNyE9P20zwAufgglxPV6jF3zl07avUYuk3dQm/idz3tkj61I55
	nhw==
X-Received: by 2002:a17:902:d4d0:b0:2e9:8ef0:cf6c with SMTP id d9443c01a7336-2f1ba16a7b4mr11282615ad.26.1796366274817;
        Thu, 03 Dec 2026 22:37:54 -0800 (PST)
Received: from localhost.localdomain ([124.126.229.82])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791d29dsm5673735ad.37.2026.12.03.22.37.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 22:37:54 -0800 (PST)
From: Fred Li <dracodingfly@gmail.com>
To: netdev@vger.kernel.org,
	bpf@vger.kernel.org
Cc: Fred Li <dracodingfly@gmail.com>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>
Subject: bpf: tcp_cubic/bbr/dctcp: congestion control not registered when BTF kfunc registration fails
Date: Fri,  4 Dec 2026 14:36:55 +0800
Message-ID: <20261204063707.52702-1-dracodingfly@gmail.com>
X-Mailer: git-send-email 2.50.1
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

On a 6.6 kernel (x86_64), the built-in CUBIC, BBR and DCTCP congestion
control algorithms are silently not registered when
register_btf_kfunc_id_set() fails, leaving only reno available, even with
CONFIG_TCP_CONG_CUBIC=y and CONFIG_DEFAULT_TCP_CONG="cubic".

The registration path in cubictcp_register() is:


ret = register_btf_kfunc_id_set(BPF_PROG_TYPE_STRUCT_OPS,
				&tcp_cubic_kfunc_set);
if (ret < 0)
	return ret;
return tcp_register_congestion_control(&cubictcp);

In practice, the failure was register_btf_kfunc_id_set() returning
-EINVAL because the static __bpf_kfunc functions were missing from the
vmlinux BTF generated by pahole v1.17.

Before b202d8442222 ("bpf: Remove check_kfunc_call callback and old kfunc
BTF ID API", v5.17), the congestion control was registered first and the
kfunc set afterwards; that commit reversed the order and made a kfunc
registration failure fatal to the congestion control registration.

Should register_btf_kfunc_id_set() failure really be fatal here? 
Would it make sense to just warn and continue, so the congestion
control still registers? Any guidance would be appreciated.

Fred Li
