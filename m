Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584210;
	b=ZoimMyGuSn7eoFsvYu9DfMOd/ZO6OGgKOn/FVS0t1/swW/cQcaEdz49H/+9nj8nzbTkr
	 q9O3YxMSfujc3AemJdgU+PkXNJ1BuBeGHMu/jer3YPOq8+50Ik4vCfxniWCWlHN8og0AE
	 vNKdQ6G49YnqidFerhWcH4/prAQsXC1xdN5iZy4/smEGtFMkPPpbZoKjc3u3KTCBkFbCb
	 bhjhXoKuZxztNBk4tpS1UKFDakJ4tDzWPUg+/OGi88AFf2szpY8vu+VTZrzW4RHw+/32P
	 BSSIIf7/IasBxgSObtLOJrEv9BepwiDABkkZxxfhnHUqg1xxkQKBJrM8fdHMsQzz5Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NLmJ1rOPNWysRtHV+0DF0OtLWDcXXY2Aak+U5wiyZ0E=;
	b=WPEqDirdd2GA9zBs4nNPYi13fUT1faTOTsXIgJ3J0G4uVa1+QaxDUoQ6F9iBKJsZreTm
	 1a4xPz0puuIgeKtUDRQA9Orc0W3u6WnX71HrctekT22+rdkaWqPrSzjzezsbbmQOXyTPU
	 r4FZNcRvcgzdmZfzCkXc3eVoQlPvweqhnpzCepiVSr7+u9sKE7axUZeXCNkc32DQHg7Wb
	 0CIM8R+SCdrOUYPIR+Ofd8dVpRDGafMzwSe+R0Bzc6m5d+QIHx7sbvU80+YAINT9hWp3O
	 4SA1YZzOrJc/5KGGykmxwXAJFRqDYi2TusJRqeNy9ZbDsCtZLW2ahRbsRE9KPCBATHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yEf50FXv;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35248606A683
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 22:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35248606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yEf50FXv
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso7196550a12.3
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 14:43:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798584208; x=1799189008; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NLmJ1rOPNWysRtHV+0DF0OtLWDcXXY2Aak+U5wiyZ0E=;
        b=yEf50FXvw7Fb1JL83zGnTj10uEnDFxvv6Ley+RPedjGPc6zyEBlgiF6rwGwo8sRijV
         vq7zFw7ctGJQJgHciVUrZ+XJ2b9fyuU2sG6JJQtFCheJZ7Bm03A5KhJtv/1EpgEgb3xk
         ZHlwjRTk+R75PYu+TphcEFbzc7KtgwexD/u5IWjzvI3e2gyclFfVVsnT67CieGY2UoQu
         yfk3YRJV0o7givq52lypMZKsL2OtoGbE51T02b+Apf4CSX493no5JWzlOHsRwwhQzLK5
         w23oRtx7GDDxyXrI/8/Wf8RqLwQd+Eil7qwr9hy6wtBxMBNl3ri+x18Zhisa0/jkQUC0
         J7Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584208; x=1799189008;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NLmJ1rOPNWysRtHV+0DF0OtLWDcXXY2Aak+U5wiyZ0E=;
        b=VBcAqI9zDPVuzNbMUtZJT3HrSXh7/QC0XcsKPPk9rnI88fr//W1zvVgsewA9BbpGK2
         QaY6DVlu/U9bAVVQ2dJJZS4EjqRyKWxUFTr7tnSXPIyuqFWSAhaVqaHteXK1vEbo4pi8
         FRhsI2nq99EvrES28BpOcEV2OImct1lLImWp+3Cesi64/6TSU7Xxo/pvKyfiReDhBrBt
         loVQ6EO6qcCOJqU7dezKTxSRctOK5buI0texOy11N87N2RHUODabH0GJA7CdXzHX0a90
         80meWZT9sz0rsDnh67GAC1brtsACZkmwNgaEUEbNiCz43ds7BEgtC6QrKsZkvc5yvZnu
         jkFg==
X-Forwarded-Encrypted: i=1; AL+hErFCFMQ0P177sZbrYL+9wkwnYCPVHOY1jQ5h2W3JVs+ArL4W/UE88isZ5FQ8D5STfnvOJV8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvHzflCKGUGA1U/SeQC3dxl7qa7SaZHGA1+5j2q3LAErRsJuFk
	aUD+9j+kZUkewZw47DTI2VTzMiUzRpscywYAuWzRPvKrVWK0OZUJ0xSF
X-Gm-Gg: AZFdTZdOfL3NR/Xs2cKCUw7qUc317yvMFx7aoOsoZEpdq2bO5aFsHUpuBA3dlhP2jcc
	faJhUqJFXOPPuODxW5KknhbPMIxPeMMU/3tDdMWL1z0J+7Xk/cK+XenOZfJWujOE+SefbZxPyOp
	Queucok7T0kphlnPgDXjiw8udHYeBpnHWoNv8erKfpAEWF52zdrSvRcnGsmP3+rBcLo4oY564q6
	KtMVPopit/SU9EZ1uSZVF1cpy+jTSv31CfipW35zmRIyb0N7Edpo87R0kIJFtsdpaffYg2DqYF1
	pQoItGe/ikFRhZNO1v6zZ8LQW6ie36I3DgBbJ2f6hVsD/hCxDuTTXHBbiDJAVaBJ9RaVctXpvZ5
	emRL+eez+1SyatP1pT+k/mE1rBs9RM+qajBBFLBD74+5KUU2A8xO6d4S+00g6KuvoTtEDa8V7xb
	ADKnFd/1PHkTU3/A+L2pccHQoN04RDff8rx579AoD51PHP0zRNyon3Gd+0BafHLxkNm1qz3Hkso
	uJX9AFSz6ZCCfnwVdZgqqdawLmKNMX3AdSeFnkLXUmBKmWvMrLZnorBgyh4KwxffR3fLpgucyGI
	SvE4AQzFgPW+212Xlo0MCtpHnqVJGc3RmxvIegIsgGe5YOPFeF2Z5TlMu2g0BsmAAKRgkSiFDON
	jnukdKtQQSZuxjk6AJqNQV7K71QDi3FyZV+xZinF2TzQ2Km4kG8Xh1O1QepID70S9n81t3kHksH
	odPAF0vQEHTZO5DC3LXSiDULiecMSJ/En1DSyJWMLS
X-Received: by 2002:a05:6402:3716:b0:6d6:47d9:40e0 with SMTP id 4fb4d7f45d1cf-6d647d942a4mr9185482a12.15.1798584208446;
        Tue, 29 Dec 2026 14:43:28 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d02e5279d1sm8084924a12.25.2026.12.29.14.43.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:43:27 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	hbathini@linux.ibm.com,
	chleroy@kernel.org,
	naveen@kernel.org
Cc: martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bpf@vger.kernel.org,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	linuxppc-dev@lists.ozlabs.org,
	Utku Erol <utkuerol71@gmail.com>
Subject: [PATCH bpf 0/3] bpf, powerpc: Fix three more PPC32 JIT miscompilations
Date: Wed, 30 Dec 2026 01:43:20 +0300
Message-Id: <20261229224323.1656722-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Three fixes for the powerpc32 BPF JIT, found by differential testing of the
JIT against the interpreter under QEMU:

 - Patch 1: division and modulo by a constant use the wrong kind of shift
   and the wrong rounding. The result of the unsigned division can be
   outside of the range that the verifier tracks.
 - Patch 2: 64-bit right shifts by register overwrite the shift count when
   dst and src are the same register.
 - Patch 3: sign-extending loads leave a stale high word. The
   BPF_PROBE_MEMSX path was not tested.

These are independent of my v3 series that removes the MOV folding and masks
the count of 32-bit shifts. The two series apply in either order. The tests
were run with both applied.

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
