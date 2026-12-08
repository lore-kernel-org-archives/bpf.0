Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706623;
	b=rzw16D/4AGLn1e4ZHWChQjEoqH3s2bCwnhJaFSbD0fS2+x48UbmMB9xmB+Xfk7FAo7cK
	 poKmHJUntI98/ZVwAc6y2ChMdylahHq2R/AkF4NtOJ6ZIk+I+mzyg6LS48eecXJ5bBQRK
	 g726Ke4up72XXzWZ4YS0HiyioY3osQgjcAkLyr4oSnmNuEjkIk2HtWJbEm71FxZQJyJvN
	 CUzrgAcAbSOemSSrdRlzGj01yk7tGxZ/fhuPzvNLBnUEhtAgC1xq1Fw0zCa2FyBcIGLUa
	 wH+Z0TVVdAT+KS+HzOyTwrJAG8negE+/GpiJjJVkvC5CIuvbkKcK4y3vqtBR7NDg40A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z0kWkpAp1uWtsKwDkTmfAaBysJefe3QP5elBWSNuAno=;
	b=tZnAHR6nAw0yE61KmJKxJD4N6vVUk3Inv/ysthvMP+W6Al0ieKULVF4UJRrcYc9dfvet
	 MsPy2sxP+3TpK7UJYqbI5wrcKxdxSAYs21LHjBTWfoLycyINNwt7J0dREqbuUUqcKP7Iv
	 ceaKNqqZG17UpTqKRRF7MgEnDDMSW1NCnEznZIvMpJd6j4LhpuQcatWW7+oKG5TKx8Tzd
	 dySbNxCjwKCYwutZbCwsG/PbS0wVUsKzrs5qGtH4GjOARyB37hanAHp9WCA7yYv3lFLal
	 VcQ32JKv3w4TGW8UOC4uW6bAYTmVWVQ55iHicIiQXI3saIOj3WckauDm/tEtWh8tXJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FdNBX67g;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39CC9606A32F
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 05:10:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39CC9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FdNBX67g
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso1749560b3a.2
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 21:10:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796706621; x=1797311421; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=z0kWkpAp1uWtsKwDkTmfAaBysJefe3QP5elBWSNuAno=;
        b=FdNBX67gxWKoMYbXmbTd+IsVKASk6lPKt0O30yzJo+Xhedx4UWgvtkup08oNHSryj6
         UlrhbinGCzjfZ5j7WFOTJB/AA/7pEJrge1487QyuEBMpGALw8DRJtFuJuCLwyqtDl5o4
         WF9lWcgE1ZqPRiHf2RTNHRBOPJGhne8eAgiuKMm+lY7EpzSTQVTbGSrKfV28WxJ7ZZgK
         aZzuH7YGyyM4zmpFxXIDNYaOTSr6uobMFDyveT9WzUsr+lwngK6rr2BTqPVvVqzE8DKo
         EE3UpRRMZ70mwd4bCgAWX1V325kSjnRxsciwCphS+KfCYkUUep+B0twU5dFAqYjGgG3z
         6kNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796706621; x=1797311421;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z0kWkpAp1uWtsKwDkTmfAaBysJefe3QP5elBWSNuAno=;
        b=Sl7A2Za6rmh4uJ83fyFChsbWbSVKH1Sw+SVXOmlkvrWuUubPUFjMhb8zpE9Vset3N+
         eKdA4TaPCtwQq60//iE9JT7cNi6EnsHBZk0AZlf7WiKlm+DMmJeUy0vXXp39rMzDKKba
         XvOxpE7ovACqB5zg8kZGEuelygpE5jRKO8IJwTeeujo7U6/QFLSDmc6iBCPzMnW6taQa
         cvZpLzjoSH4ciXFa9PNX3TDXTjV1QrNKHNekbbBBqeKbtmhnrfNS4HvLpBdwm0ROxJ4l
         34jOADCP6GIphL+MGsBn5jFl8ao1kn0Pqmg9wnGktomXe8LE3l+huj3b/xXI7ZknSFxS
         Dymw==
X-Forwarded-Encrypted: i=1; AL+hErFr4XCcIqwtN/GMAq7MmfyfBDTfSE9mmVz97614jM3U4k90VVwy22JgpaUn9M/HOueEbJs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9DIBiGCvZw3RP75aLfMmmrcsc6GFyzGpKsSMD0qs529Fwst6eP
	IAw2T8fEJdndnbdAl7gp6Cso589LEY6SAz1rvZTRyeKJg8jJhAgp0OA=
X-Gm-Gg: AZFdTZcjB1bMsiqBeuDWM7OP5v97p37Kr7s5l154d5GvgVSc7rCJXvBkU6B2KK902PT
	OiWv984HkmJY4xi1xu74qUVMAP8XY+ACFPT2bEa1OM8xLXJ2ACxdPGow/G5wOIjkW96gsbb3ohx
	EKBDN5lLfgnjhHUoTtZUaVtGYZaQ8wMl5M7TI8wp3OPRZe56psLSRjnqY2KX9N3LI0qKRNI8/74
	oLdz4KkbYJt/nagE2+Lcetdf8BLqmV8ExuYyxGOqg1Iagz0hK0VpT/pdXES015nxH5pnXT+ZgKK
	3aQP+8egfiw2GFtNoft9zIbwuf7vhmtFU/lWxMMV6CO09/smVSZx7yHy3JkAfjeSDvtDUchEOCq
	R5XXHuRcb+BsPSvrJSYwR/g+8VLuvZMDs9qiuaI3eYDA0Urks1QW0b8athVSO4KO7kgrGYSp/N2
	zZTlVQ9+15DfP4VjfsUj02z75VoIRKYAdwtOCgmTac72rjBv6eteycNpvnwDozq2dWBXdYYQ+T2
	zAEo8CWwjDZnjHCkxTAWASD2hSZjdPlibmM0A5LzgYdpN0/AQtFIul3FjcOlWlnJD/N+2Cyb12H
	D5gMQYAGbZzssb9/BH5GAoU4pvQAFaRZeLq22sEvntlk54Xzr0aaKLl/mo0eYNDbY6H26Q==
X-Received: by 2002:aa7:8895:0:b0:8dc:6d4f:3cea with SMTP id d2e1a72fcca58-8de2e4d5df5mr9984306b3a.44.1796706621400;
        Mon, 07 Dec 2026 21:10:21 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e298b5518esm2330559b3a.5.2026.12.07.21.10.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 21:10:20 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Xuanzhe Yu <xuanzheyu6@gmail.com>,
	Yige Jiang <yigejiang86@gmail.com>
Subject: [PATCH net] tun: release BPF program reference when attaching it fails
Date: Tue,  8 Dec 2026 13:10:13 +0800
Message-ID: <20261208051013.17645-1-yigejiang86@gmail.com>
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

tun_set_ebpf() takes a reference on the BPF program with
bpf_prog_get_type() and passes it to __tun_set_ebpf(). If allocating the
struct tun_prog wrapper fails there, __tun_set_ebpf() returns -ENOMEM
without taking ownership of the program, and tun_set_ebpf() returns the
error without dropping the reference. The program is then never freed,
even after its file descriptor is closed and the device is destroyed.

Drop the reference in tun_set_ebpf() when __tun_set_ebpf() fails.

This was found by an LLM-assisted static analysis tool under
development. It was confirmed under QEMU (arm64) with failslab error
injection and no other kernel change:

  echo N > /sys/kernel/debug/failslab/ignore-gfp-wait
  load a BPF_PROG_TYPE_SOCKET_FILTER program, open a tap device
  echo 1 > /proc/thread-self/fail-nth
  ioctl(tap_fd, TUNSETSTEERINGEBPF, &prog_fd)  -> -ENOMEM
  close(prog_fd); close(tap_fd)
  the program is still listed by BPF_PROG_GET_NEXT_ID

With this patch the program is freed. The fix was tested against that
reproducer and the tun selftests (tools/testing/selftests/net/tun.c),
which pass with and without it.

Fixes: 96f84061620c ("tun: add eBPF based queue selection method")
Reported-by: Xuanzhe Yu <xuanzheyu6@gmail.com>
Link: https://lore.kernel.org/all/2026120712-erratic-refresh-3357@gregkh/
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---

Notes:
    This follows up on the report discussed at the Link above, where Greg
    asked for the fix to be sent as a normal public patch.
    
    How this was made: the bug was found by an LLM-assisted static analysis
    tool under development; the patch and changelog were drafted with an AI
    coding assistant, and I have reviewed and tested them.
    
    Testing (arm64, QEMU virt, v7.4-rc6 292ac9b693fa, failslab on the
    struct tun_prog allocation, 8 TUNSETSTEERINGEBPF + 8 TUNSETFILTEREBPF
    attempts):
      without this patch: 16 of 16 failed attaches leaked a reference
      with this patch: 0 of 16
      control runs (attach/detach without error injection, and the
      previously attached program) free their programs on both kernels
      tun selftests (net/tun.c): 103/103 passed (91 pass, 12 expected
      failures) on both kernels

 drivers/net/tun.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index ae05b1e58aba..e08502727dc2 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -3208,7 +3208,7 @@ static int tun_set_ebpf(struct tun_struct *tun, struct tun_prog __rcu **prog_p,
 			void __user *data)
 {
 	struct bpf_prog *prog;
-	int fd;
+	int fd, ret;
 
 	if (copy_from_user(&fd, data, sizeof(fd)))
 		return -EFAULT;
@@ -3221,7 +3221,11 @@ static int tun_set_ebpf(struct tun_struct *tun, struct tun_prog __rcu **prog_p,
 			return PTR_ERR(prog);
 	}
 
-	return __tun_set_ebpf(tun, prog_p, prog);
+	ret = __tun_set_ebpf(tun, prog_p, prog);
+	if (ret && prog)
+		bpf_prog_put(prog);
+
+	return ret;
 }
 
 /* Return correct value for tun->dev->addr_len based on tun->dev->type. */

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.50.1 (Apple Git-155)

