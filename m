Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109143;
	b=Ex63MyaJnHTnRCFXYXeKGaFexiWAhiQsC2awAK2BMvTc2tPucrnz73X9sj0BUn630Zsa
	 sLETGecBXeWE5TUaoMMubfn7vfYuBgOFKV8h9cKzQ6TsfC8XaseImyDLa79fOqXnsV7lX
	 gJDWS5E/nfh0USSYyzGBdlCg4jSEq4s2OsQf0pWZ/ojDwa5ASwQxjdiEiwooay5SGb8b7
	 Adc3IsO2PLzGQQRcTlV3QodFt3NdUHLqVcdH5oFTlLPj5q4NUw7X6lS6/nXgSM0fc4l+p
	 3bUAYpxAxDUCLcU0KKXqw1ZXCgd+azYL1dNz94VLBTJKyveQhb165EE+0/XkuAljUXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C/Pg2cqIlCTtgxo4YXnUvLycDq25+RMCWCZP9JnOpjs=;
	b=ZE9h8K4Arnd3FYigvFrP0w/NGUrMQdM/UoC8SZ/eZxlve0aEQJC++ufPD7yCeicnvz95
	 3CGq3NRrMb3pNAIdfANAJUu1JR6cevxBn+abVsrX2j8/bDSxTRzNNIY/XKD7uzCEsMu2B
	 ZB20p6kgBF9fx6uyuDCPoMqL+tByour1OwRP7yo/5OCzJQAB5E5+mG9KQwesLoFb7kH88
	 mIDv4um/aoM03Pb10umGJWDfZDS2wey53cLWboMTYCAVJY57/lwkzL4A/mWIqVDAilt62
	 ZL+Dyzbcdmcz6OTShH30ocB+uUGj1JEthlVs4zTzcuspphuEuM1cDco/qpww/ZdoQBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="E1kKDu/Q";
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF8A1606A699
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 07:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF8A1606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E1kKDu/Q
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b87040a20bso1554915a12.2
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 23:12:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796109137; x=1796713937; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C/Pg2cqIlCTtgxo4YXnUvLycDq25+RMCWCZP9JnOpjs=;
        b=E1kKDu/Q2wP0X6Izf2dIPyspjIoSZRRs45aByriMyx6YXJpYpbX6gQSBrHbWkZLut4
         v6D/qUnQLrzn0ROM7Q/pKF6Xto7brMVMqFOikwLYv5Fj5M4QuFxB8hsHjk9XyxAaOSIu
         /tvsjfcQHq0I4dneJFNAT7cYzsV2ZaVfDpUIbp8JUw06iGIgAt++dDVMuCtsEhfq+3ZS
         YagqDwZASLbzCmRm8E5uqQBnUJZeyf4cT1Jp+GsT3xdnJA9JxLPfpGVosZAGwJRi5w1G
         1vsk1HDqU2jRUs5mK80UM/5J/TsvGv/rwxnoiFU+nCPVS1BagDrrsHkXM7RdZ/JSl0p/
         cQnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109137; x=1796713937;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C/Pg2cqIlCTtgxo4YXnUvLycDq25+RMCWCZP9JnOpjs=;
        b=Kj9ISHvpHEpFmHNXFiUuz9PW0t8+c0zhnEl12YBu6EAzmvQV2H+40CKvyg2iJMICvU
         1GlBgaW931nqwLXXTTnrK4nZPp2sNto6FiHh0l3Oqt5DKfpgU+/sTcpzcaxU7mJqCiMv
         GvXItQgzvQdMxb++UN1FJDyxDydg0Lx+1Doyga8eFuzFSO51qJdSWleDWKDrVXvQg/lb
         Xt4/sm3qNxZ1HPLLhKxlIIbQMYwEA6NSf9Gcz5mAnrll1IwRtvl29k+CKaWHBF7IWk9U
         DBU0WjUnLEPfuselMqqjN4oBSQo/ql+j075c3+XL9/Q8lSxy8ttRFrOph8MaVBySsQ7J
         buwg==
X-Forwarded-Encrypted: i=1; AL+hErGk6/p6lj/EvypQkC0nqrrNHjxLtWNkni5MNvWOIr6Hsu91FtjevfV73OYddgCwnHGhr48=@vger.kernel.org
X-Gm-Message-State: APuU4Z8p4PZUaZyEQh+PtPOV8/6Nk1SY3L3DbDaJKFynlxX28vfdtwti
	hRoxFkSWuJsttcSogbDiJ42aUBuOVVG2wLVBV36EH9EtjYxRJILME3XC
X-Gm-Gg: AZFdTZfjdpEvEf2vGut5IhtVKexHAjUPDqE9dKnwXO3y+XnO2Omj5bdt1x9cvDW7xFV
	ElLCpCFLUjt4Rip9LNFX0YWC0a/lhGOeGAnbl9fZUkOeW5RNo7IV3HYvIEfoHp1JRPqcvDvFF7z
	Crw7BTr0VDIhOwH3oTjkh1qiyI7SdFnTpLsJhNOIXSGjc8jis+y0k2ks5+Z91HmEQ8y/8Pj/ztt
	UtZSobGrZ4NmejGJEhoKR4VyVYgrLR8H/F1ynf2DKQNCLRYOyfQwny0KVDG/TydQlebw6cJn+Nw
	g1Qmt4IdqDTEmHSI73ZQw052+Xs7kpBDfTD9Wb93ZluixZRhb2LBNy1/ez/YDF8Z/Xp0qjM3d9q
	3Xq+U5Vk3yU92VjlKCjq83zbDUxOm3wD+0MzFdD3xm/dW29JGnwztmVLe+ioruVuFjHd3K4PBAA
	133AkEi8vTlxOMQZTTnlriZus0Sx9OP/yZupVl8/Nr1tPaDPPHAtkEp7HCw0nTectY7suWryTJA
	isKV/xRc/Xyy9RFpZ9zSsOi4OLxZ6G4BApyh5BkQbC2O22E899uTI7FvH1cYQrxOhLNTzxCO/DE
	e1Bdw8bsKNkESa970WzjVhK8UC/zD3piLVtxFBu6X+mQF1rnG/iUfvL5zZxfesUYgNG4Q33v
X-Received: by 2002:a17:906:bb12:b0:c52:3e7:c1d3 with SMTP id a640c23a62f3a-c5203e7cac6mr572626566b.0.1796109136795;
        Mon, 30 Nov 2026 23:12:16 -0800 (PST)
Received: from Nuel20.localdomain ([105.117.39.242])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef91efsm593366066b.14.2026.11.30.23.12.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:12:16 -0800 (PST)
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
	Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
Subject: [PATCH net-next v8 0/2] selftests: net: veth: propagate check failures to exit status
Date: Tue,  1 Dec 2026 08:12:04 +0100
Message-ID: <20261201071206.7311-1-emmaonana18@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Four checks in tools/testing/selftests/net/veth.sh report failures
without setting ret, allowing the script to exit 0 even when a check
fails. Set ret=1 in chk_channels() and the three "bad setting"
negative tests identified by Tianyi during review of v2.

Patch 1 fixes the invalid TX channel test, which used nproc + 1
to determine an out-of-range value. However, nproc can be lower
than num_possible_cpus() when CPU affinity or cpusets restrict
a process, meaning the kernel may accept the requested queue count.
This could cause false failures on a correctly functioning
kernel once the propagation patch makes failures honest.

Use the kernel-reported max_tx + 1 instead, ensuring the
attempted value always exceeds the device's supported maximum.
Spotted by Sashiko AI review of v2.

---
v8:
  - Rebase onto current net-next (no content change); tags retained
    per Willem's request.
  - Add Hangbin's Reviewed-by on both patches (thanks!).
v7: https://lore.kernel.org/all/20261124214025.11603-1-emmaonana18@gmail.com/
  - Fix [1/2] subject numbering, lost in v6's send (reposting
    promptly to repair series threading; no content change).
v6: https://lore.kernel.org/all/20261124211645.5751-1-emmaonana18@gmail.com/
  - Squash the two propagation patches into one  and add
    Tianyi's tags.
v5: https://lore.kernel.org/all/20261121182217.4609-1-emmaonana18@gmail.com/
  - Retarget to net-next and drop the Fixes tags
  - Move the invalid-tx fix first, so no commit in the series can
    report a false failure on a correct kernel.
  - Fix the subject prefix on the invalid-tx patch, lost in v4's
    send.
v4: https://lore.kernel.org/all/20261119003003.40482-1-emmaonana18@gmail.com/
  - Patch 2: use if/else instead of "&& { ...; } ||" chains, keep
    lines within 80 columns (thanks Tianyi for the review).
  - Add patch 3 deriving the invalid tx value from the kernel maximum.
v3: https://lore.kernel.org/all/20261116084107.6675-1-emmaonana18@gmail.com/
  - Add Tianyi Gao's Tested-by to patch 1 (thanks!).
  - Add patch 2 fixing the remaining three checks.
v2: https://lore.kernel.org/all/20261115214702.50817-1-emmaonana18@gmail.com/
  - Correct Fixes tag to 1ec2230fc721.
v1: https://lore.kernel.org/all/20261115212117.48496-1-emmaonana18@gmail.com/
  - Initial posting.

Omokefe Emmanuel Onanaroghene (2):
  selftests: net: veth: derive invalid-tx test value from kernel max
  selftests: net: veth: propagate check failures to exit status

 tools/testing/selftests/net/veth.sh | 31 +++++++++++++++++++++--------
 1 file changed, 23 insertions(+), 8 deletions(-)

-- 
2.43.0

