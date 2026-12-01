Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109374;
	b=ltnk3DwTnXtVaVuaTEoWjch/Mcf7ONDA7+X9yzw/wBizLIz36VPMGwxPwD7ZmFq+rh5U
	 oblbumF0F8fDqMMpL1z5vYOp3w+G0udCTN3SF5hKpX582+SzUof+PuToaLBVE36TOkcpa
	 ctsnES51GVfa+d0z2cqmayskLEVbzNyR+6pdsyCKSbHWZqGA0lCULYR6DOkb8MlOx4rnL
	 amnJBBd/rhuTxtBgYEPTYnNZMY2o+HqQETzkoA2stQ4bDIS/c1RuUKuNAqgp2hPPNqqg4
	 YyzniEH6GzPh3XBRdTJIXRuUD77+IFQKistZrArjHEwS/zPhQvmlZ307QLAnf2LCfmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nu6KyfgRoJbfPhejdKDYVFE1rytq3/qsVbcDolO2Lsg=;
	b=fRhxzjMFbk5hESTV/r8+0wweFwgsacYIAWEZ7zoJ+u4VfU6hNq4TD1rGVH40KNNJWlx9
	 WxoxAyj60xTTWGx9KQ5Rnq6lSFo7c7pHEIaduD+6FNbV9/9jowRKxCdrbXdtDK58wnKNL
	 ATVFUfxqkunJ1rgsj6I/bVoGk0HQFZbAw9qXTgkNBpUR9gcbJ7/3YZf0VeMVTUomgzKLs
	 cm/C+Ptbvy+3vUNwlux40Ldc75RrPQZPP23mmPFDlb7f6zlR3djA+aiBIqAfW7ZGNHGDK
	 MdPeeyElXZlHQfOY70yqaAtug0bKmhq30v1Vyy6Tgcl0Nq+0A0S0zPzVke6S8ZmBK5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wlnUWmz4;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9802C606A6A2
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 07:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9802C606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wlnUWmz4
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c504707acfeso127086666b.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 23:16:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796109372; x=1796714172; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nu6KyfgRoJbfPhejdKDYVFE1rytq3/qsVbcDolO2Lsg=;
        b=wlnUWmz48yNi6CX9g8kUblkkfPak4hcasgEG3r5ZSfh+/ewu4PsBD0R0wjSs0/VIoa
         8vpomULVoLjjcjlo6b3RdCxHJUvN2GKtfWwclq1VZfzxa0IaNkijbrJR7hRXW2y1+JkJ
         G4KhM14j8vmVYJ13lmWjsj+jamLWighlkOrOzvyNwk5p2u1SN49yKRB1wdne+rf3oBsY
         KctLxrJ5mklynJen5lInOqAvs4RJZLXRFNvL7wtdSDeCqVW3dA0SKF75A7w3V+q4p0Gj
         W9+KvI3Xiu5cNrh9b9zw331fPs4oB4zRkYPAr6sjNhNQK+as9NqvMFmRLHWBj0/WDxjw
         I30Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109372; x=1796714172;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nu6KyfgRoJbfPhejdKDYVFE1rytq3/qsVbcDolO2Lsg=;
        b=ACJ2KJfX0XqRNEDLXdbW6c2qyJH+taOCWaSlvmbyoRxKQxE8Dx2zok8LxdGyan5VGG
         EFhPTCjU613gSW7cFopACtV7xnvj9hVSQa2IqOo1oiVOy53kmhbq5YVLtiDi/PQdQTBx
         OyljGl8G4s6FqSHUYw+MYJZnaD7sN6pdAcYGkfH+/ONx1B5zMBe4vmnOvPEbobUM1Qly
         obyC7j/Ghuuyjir9vZ7/s9sv59j6bVKxyPIfqeHWch4oO7uDSRNzLYW++D+/THoGfqLh
         aCgE2ZKWwlbzoQgUKgDA7l+NRUjvLlzQ8++FfT8CfhCcloGc18JI1UiMiVjoJ3hTMYE7
         3a+g==
X-Forwarded-Encrypted: i=1; AL+hErHSPxs/m5x5cjfVYDet7Cph+/w0VyOV1l7CH7B0AnU45FixJQgnlUT1zzA/29wZrxSJwYM=@vger.kernel.org
X-Gm-Message-State: APuU4Z97I8Na5i8tm1/XKPxRgBm6ymFOXK5L5pg4gcKIkcKfaIGlll9S
	rX/wjHW2g+LkXot+F6wIh/cNm56Vjh1hR4wvFRl2VGNnrZtaa7lWsE43
X-Gm-Gg: AZFdTZdVhLgDTMYjH2eOq60CXZZm7s6lFQEIWE69xWDNMEPsBonNRVubhs0jgHv0tWp
	nyaUYa9882Hw3XsDL2Da9MbE/+qPcr8CY1O2qrWWYZjXG0rHFFFW6EegrommUMjpp/e1PY9PZIy
	bapVAZwcL/lI8ZVhXrrOCpe+22i7ocEPpF6xLL6I9fFSnEyGvLYT/AYpkZroK9J6cxNMuJFLg3c
	nMfkoh6bkslvPz2IL4/Sc+C8nefNOGmnSDSlXs0MmjDHzIS+mcRLI5tSBkoECVhPTGwbZXD31jl
	S5U/8ShEKJUGJoVDAg8w8Dv6CJ8X4wRJyp7HbuC+T5sEoBJWBhHqOMBOJp1IuZmGPcViXKNa6Y5
	C+ukLKm3KSAVFts2LPuxXyyAv24OOEh9CigkmTjfZrg7tSKPkc9RD/MI4Pq9QxqOVvh/h7+zGZB
	d7oGvduvBHvTGHlLpdcchiVN4LEZAqQo0v6oVJKbIfbOvMjuwuVyQDiW5k21t/LWe1TW7hLWRgz
	GFCWef9VJ9/dbSLJ60Uq4641CKjZacEUgy5KMY4xLWmE2Fmg0Pp/YaA/0sN7Cn++RZus6WQNf46
	Z+8Y6o7LbyPjvt7l3ExNhhiomokdAuF1gEphvBR03491GUV/+A4aNTkMrsBjf4G/jMbu4RQDPQ=
	=
X-Received: by 2002:a17:906:ad93:b0:c41:8e21:4d62 with SMTP id a640c23a62f3a-c513a4391ffmr2495745566b.1.1796109371847;
        Mon, 30 Nov 2026 23:16:11 -0800 (PST)
Received: from Nuel20.localdomain ([105.117.39.242])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b030ed9sm1248376466b.86.2026.11.30.23.16.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:16:11 -0800 (PST)
From: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
To: willemb@google.com,
	tianyi@cloudflare.com
Cc: hangbin.liu@linux.dev,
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
	emmaonana18@gmail.com
Subject: Re: [PATCH net-next v7 0/2] selftests: net: veth: propagate check failures to exit status
Date: Tue,  1 Dec 2026 08:16:02 +0100
Message-ID: <20261201071602.7924-1-emmaonana18@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <willemb.18c9c8b6e72e4@google.com>
References: <willemb.18c9c8b6e72e4@google.com>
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

On Sun, 29 Nov 2026 09:42:56 -0500 Willem de Bruijn wrote:
> This no longer applies cleanly to current net-next due to recent
> changes in tools/testing/selftests/net/veth.sh; please rebase and
> resend while retaining the existing Reviewed-by and Tested-by tags.

Done in v8.
https://lore.kernel.org/all/20261201071206.7311-1-emmaonana18@gmail.com/

Thanks,
Omokefe
