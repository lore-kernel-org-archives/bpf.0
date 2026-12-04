Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364724;
	b=2vMhhGJxExB1JLAzEeT90aLq3jt4ZVjfyXk/o9X1ZK1d5Sp8uIoQavvR/ELK+2Z5j7So
	 qKH4YTNCrk7XaOwuS+ucC9MFxooKpgzp4qgZrGH3GIqxXXEYyIZFwlJabpqNokTh9d9RT
	 0pXZCdx1t+4rgLvHYh1ElRXHx7W/vjKPPRIF6+ljIdgEdC+GlZ2JdY9N6eMef3oSzgNuu
	 q+3kksod+b/w7zxJvRPVt5XUq6s8wp8VmZyvi2njpTm56ZKF1rPzGk91T6FlS1C6AypJQ
	 rvOz6zvhOyQhK52yKv19nWdbr3IhwDL99NAvhAgR3tpKMZDbYDz6A5sLdaByfpiDnYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=I4r4hSSVQw/bb9oOKBUMWebEmWbGXFXsG4Cf3jIn6vk=;
	b=Qo3tRDU8jn6Qlv4Ak44jSqVFhV+qt2AweRtrnUCAXk1zNOVD4uPOF5ZHLdTOlh5Sv0BI
	 IsbvJVJBHW71yME9yNJUPyDcUBcvBvGl7aTjIellK34ePiG367KVHHhAJFD34A5+7DvUG
	 PoLWNj8rXn+BKzXAHAwYMxGermX6ZbjGSlWiwQ+AxU00UE8bdg0ShDS25Bdb/cuf85XbI
	 3ACvnZo8znP8xOk5v32p1ep6oQFxhrn9ZGOxGRqBjSb0Bfm+rmvOJrcL+Oqs7Oud6hPoP
	 NI5Z10QXak16SPukARq5Blwjzn7mikMC28TxF6zKZsB1om3/W3/Rj0qv+uHF06HnwSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oIQMxXYQ;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA9B3606A32C
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 06:12:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA9B3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oIQMxXYQ
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b59dfe466bso1106525c88.1
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 22:12:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364723; x=1796969523; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=I4r4hSSVQw/bb9oOKBUMWebEmWbGXFXsG4Cf3jIn6vk=;
        b=oIQMxXYQahueNtaFhhOYYychQQOGkfCVh6OyB99Q3Y7WKpn9Myi+jJBLy9iyhDP5c5
         EA1OcwSMvY/qUtSShQWYfGtztkCyGpzNEZapMJuj8tuq0OpnsAqfQ8TqBpKbumfK/PLO
         iWlUqPu5VI9nGr28J8IKZLRFdMbD1ZKQvdqJbNxp2UVUEtuQ84sdjoM+s8ymnyU++nhK
         WGjj777tlGHwGm2WqFj3cV3hCpsRqXcX6zlKERUC23bmlcTJ9QB+BjGfsDAop+9KIJRx
         nvp1vSZd7NUrRaxc4aHIwCdGCQIDU0Cn/NEQ2IQt5nJHw/MeYzjI51TdbqVkK7iQ5hSz
         R6aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364723; x=1796969523;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I4r4hSSVQw/bb9oOKBUMWebEmWbGXFXsG4Cf3jIn6vk=;
        b=mjDQiI1BFPDBRBp1yng2j72REftSB4Z+7WuY763BLpb1LCgrEhPHX54EbpzJSawoJL
         /ZeNeAg+60H07las7447ldF+29qCnKAks0rQNWY3w7YNYkJAQUrMr1g32VZKbYVhET0k
         q1hyX4IBkHLYzNT74NDGKrYBT4iyMH6q9lqCrAAI0nvEWnAqoO8/UMXMURiVAvx9Tx0w
         INL/qAp4TApn2aqJhh6vxcSp8vAG09OV3jeLMI3qAbgXfmaCmvfPnKWSVVDx4/Jo2Okh
         bLbS1iJZRLJm9txT3QAnnviJUJHwKE+jAlAdrKjrH1b4cusC8Ay2JQOLAbvZwlmHuvT7
         obcA==
X-Gm-Message-State: APuU4Z9iUm+dEZxYxosNTEYjHV6/n6OcOitYb4q7vhPeGKvFXjU+TcAP
	/cYLWwdure/42zQIZGKwaOHMOMda8gTnyIowa8TuXCM8MWHf2ze29mSmgf63lg==
X-Gm-Gg: AZFdTZf5ai+tIiY/xV/p73pMLIUI72NFYJ1c4du5u4B39cWek3RN5JyuSaDn18ovU3k
	PN2qc37VsLLvp8+Rhxu2/Y0USVQqGeYmPXiWo273O845tEcDqdzlyOrVMBz9MIch8lDGAkp66ip
	CUVhMkGCBES5lqG/X/HNihtc3wPOHQ+smqpYMq1rSWSBO672HcPcpoxJlkumTdDwX+aBmyfeHfX
	QCvGKf/KM6/RLXydrFxCodv/Skl9tj2ZU47TYL9OAUe8/CtGa9GP4p9e1YqjwW2APWE8+mpNmBQ
	QciAtbZlwYESab57S93bcKNmwNd2XDFCVa/+jOwQOsUhDfOsq/aMO6Bvu6P+y+aBfk/KP+0lvt2
	680mLitVu0IRRvlXeMc/AqfM/7p4ZIAmtaJtXYpToFekRMBfHKiz/ghoiZyzu0etMzQuGjKw5Xi
	uzJ4AMP+F+tCil2NUk4Lz9fO93ukVZN1g7DABLaigfASmms8B4cD+AOjsKjZLCfgKJhIRVjiM5d
	j1LV6cPRlwp/AgVYEo18foCO7w2IQ0pEFjPRVBcH2OiIMZk0ciBtXzc0tt9PXJrnqGkMOZNWfJD
	PSvQok4dM1rgONPyFU0b7qn+emIYcQ2cjPuXvgfsDuwWM+tCNRf3ureADstU9pn/kQ==
X-Received: by 2002:a05:701b:451a:10b0:136:c443:80e5 with SMTP id a92af1059eb24-1b5d70ced0cmr1044087c88.6.1796364722657;
        Thu, 03 Dec 2026 22:12:02 -0800 (PST)
Received: from cps-manycore-1 ([147.46.174.222])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm4721668c88.0.2026.12.03.22.11.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:12:02 -0800 (PST)
From: Sechang Lim <rhkrqnwk98@gmail.com>
To: bpf@vger.kernel.org,
	netdev@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	martin.lau@linux.dev,
	john.fastabend@gmail.com,
	jakub@cloudflare.com,
	jiayuan.chen@linux.dev,
	sd@queasysnail.net,
	kuba@kernel.org,
	edumazet@kernel.org,
	ncardwell@google.com,
	kuniyu@google.com,
	pabeni@redhat.com,
	davem@davemloft.net,
	horms@kernel.org,
	willemb@google.com,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev
Subject: [PATCH bpf v2 0/2] bpf, sockmap: Reject a ULP on a socket with a psock
Date: Fri,  4 Dec 2026 06:11:00 +0000
Message-ID: <20261204061110.1929596-1-rhkrqnwk98@gmail.com>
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

A TLS ULP on a socket in a sockmap can make close() spin forever.
Reject the ULP on such sockets and update the selftest.

Changes in v2:
- Reject the ULP in __tcp_set_ulp() instead of keeping the TLS proto.
- Add the selftest patch.

v1: https://lore.kernel.org/bpf/20261130055650.686483-1-rhkrqnwk98@gmail.com/

Sechang Lim (2):
  bpf, sockmap: Reject a ULP on a socket with a psock
  selftests/bpf: Expect TCP_ULP to fail on a socket in a sockmap

 include/net/tcp.h                             |  5 ----
 net/ipv4/tcp_bpf.c                            | 16 ++--------
 net/ipv4/tcp_ulp.c                            | 29 +++++++++++-------
 net/tls/tls_main.c                            | 30 -------------------
 .../selftests/bpf/prog_tests/sockmap_ktls.c   | 14 +--------
 5 files changed, 22 insertions(+), 72 deletions(-)

-- 
2.56.1

