Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278372;
	b=bzrAQr38MGPIbQ11LNE0sm/EAzxXD5yjy/J6ddVANtXc3Y/zWPX0lE9sbs9eZjDpQzdJ
	 Fm0E/BiW72q43krInGJwB7vQz2MiYmf24dz01zNUan52F7ijlIJqHEWgPf/CBcZxbNMdB
	 0V4t/BBMtz7Qlo89IQmqfrTaQ+hgC44YDqPAk+c7un86HUCYyIeiMs4FmxCKHmB0oAdn/
	 k2GOYmlnATcEhc4v43D61XTs5CWVwwrI7gOI0m6tEjUKORD73Xyo4So7JHHT47GmDQXtL
	 OUlSeTuKXAwOhbYSrWO5M5vNQKCACTV74PdW1Jp0UQEvU1GMr9lsn5E6EqNOklKfUUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kd2cNHplcgbkAvOIeDwt9SaUxa+AdzoDGnZ38psuJHE=;
	b=ObU/qV5cQ+eLZ4DwqLrPwmBSOdejUiHXt3VXpFqpbsTRVQLgftQzJ+fFf37+XsxScgBt
	 JUbJM8JNC24luz1ISL1/+7NkgpWW6IbYkzpWG2koDNx4hgsNLdGljOvg1PmxvLBkCkRS8
	 +3eGMrMKq6C//lNrSd6k8QxbWCWnb7Iotp6f/v13scCX/BwC3JyXjPu/Vr0GDOfblUcbs
	 A7MSrpeAobecpFKpryDr69sjcCaBORTyPvNUslyAjo8PF7tNRPZRqeGdXZmEpBO4utio0
	 1NQE1p34Nr/cEVvM2kKwfZhePoXh7ii0UVYjem+f3eDQVeUxlnqeFrPZShxmYqZBqRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umx8osl5;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA0E1606A322
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 06:12:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA0E1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umx8osl5
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386cf1041cdso15582140eec.0
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 22:12:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796278371; x=1796883171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kd2cNHplcgbkAvOIeDwt9SaUxa+AdzoDGnZ38psuJHE=;
        b=umx8osl5qbzlgckdKtSi6mMd+nvMSi5+CdF5xUMNeiObpPJVREcqoCaemT50+2thw0
         7V27kRoutE6ZDGv+9wFKBuQ2MXEtx2+bIAReLYc8QP3CBvs1G56rl1TiyCHcjzd5h88l
         vYPlCiVr90gJnXg/nPXKdPQ5ni54+pOtLTy7Y7WE0Xrz0km3eLAFalrlsrrWg7cfH2St
         10liqter5dfKIBzQSgOw78XnOrE9ISmgrIWFCb1OLS1tCYWpbgF6++GP22QpcqeYYS6h
         E50T0E/Fv6s1Fw9X86vXo1jS1wkvFKFaAqj38YlK2MQB6yn9paOy7/f/LuB0AveG/k1E
         6Bxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796278371; x=1796883171;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kd2cNHplcgbkAvOIeDwt9SaUxa+AdzoDGnZ38psuJHE=;
        b=VTuvDU9bfvObmz4DBzzxS4v2cJaVYz3qgM81di2g4EmN4MmbovFqRVuPoqtiFVgzKR
         FRRRtR089dojDmjxXlXndmyvRda+43j+seKcKOUANDgm8uyxJmYbznGzActpWYMF5vDI
         /tPiphSs1B3R54MVdbv3BCg3ByK7sImbFb2hC0jgkPoMhJAs+zvvuEprbuAiOV55FuQx
         Z6Cp+ZnWR2ulRnhu+ezeItnMHO9iU6KyXQbgW6+/XCyGlAaK0ljKI53nVx6G+ALx7NlQ
         lK/FABDaMbs22HbL6ckWTOc30BN5t7/Q7IHYkfEGVQeK1r8tSLyQgs7LX2giXG7Zb0GY
         g1dQ==
X-Forwarded-Encrypted: i=1; AL+hErFU45xhDOZ66F+xoXWvqaPazMzS2CEfn4gsciPehRH1PAdhG/AWkoo9UOfRXxI5Lq2Oklk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9wisMsI2LOjj58zEw7F1Rl8FrFQdRnDrA7Ug9kXbOFp1ukdOJt
	jDX8+pSOojq2ECQIDKI/0yMxEi1yyDj/oi6wjNpWO1jjAL1T8IF/IwmZ
X-Gm-Gg: AZFdTZe7rMNTIXSm8YUQxGptKN0rTnlSx6ParQHE3sNbhPq4wO2kFk93E4a+gZi1a1I
	H7qt9hT9EU6uWLWyXxAYxZwPouJ1t+yg207nzLSJVdcyygmUxqhcoFtFjI9trbG7ZyBh/5R10cD
	z4IfHaxQWF5AoYWL/n6rItiEzC3nzWSmDahrzZEoLtTwYWoqAOOV6lVfhWmARdMyzxRVGYnxcHj
	YUiDZ/8TkEhB6G7BIXADDScgYgCZ6F0FjSDiqiatgt0JH1AV2/D3XiJ1jZX3yDq92EO/97+bnzt
	vuHtRHaROlR6HILaS1flUp6ax0QMKEA+QnOmah7p1XQAb+jg6Eo5g+Aor0VXty7F4DsyOYs+WnG
	OmNCF+DX+mHKW9Emza7cG0cTvFqjIV9Cd5bgta7oHlPDB6/Kl3SzJgkkS79+vdK8bAevOnxYf4x
	dwaB3ugpLOA2X1RM1Vaph/x83KcdUoGxrS9ygs+v+mmDhXSmJA0QL471WpTs6u/6Sfk2weax0i0
	TxiNTXA/kT194HbFMya8qGVABIqkH2K4p6ghqIynq8tWaRdWPU7R295cLJeus5s8ZDoQg7Uc2bC
	WzE9dfAos4Jo/JrkTXR8cBBglDkBx3EqOXwyOLEmWHHt
X-Received: by 2002:a05:7300:c7c4:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-3856c4b839cmr39579718eec.3.1796278370974;
        Wed, 02 Dec 2026 22:12:50 -0800 (PST)
Received: from localhost.localdomain ([2406:7400:51:44ac:c2b6:f9ff:fe77:10a0])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38730405b61sm12074437eec.24.2026.12.02.22.12.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:12:50 -0800 (PST)
From: Amaan Cheval <amaan.cheval@gmail.com>
To: netdev@vger.kernel.org
Cc: joshwash@google.com,
	hramamurthy@google.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	bpf@vger.kernel.org,
	willemb@google.com,
	jeroendb@google.com,
	pkaligineedi@google.com,
	nktgrg@google.com,
	jordanrhee@google.com,
	przemyslaw.kitszel@intel.com,
	debarghyak@google.com,
	treapking@google.com,
	Amaan Cheval <amaan.cheval@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net 1/2] gve: do not verify the XDP configuration on program or pool removal
Date: Thu,  3 Dec 2026 11:42:14 +0530
Message-ID: <20261203061215.487858-2-amaan.cheval@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261203061215.487858-1-amaan.cheval@gmail.com>
References: <20261203061215.487858-1-amaan.cheval@gmail.com>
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

gve_xdp() runs gve_verify_xdp_configuration() before it looks at the
command, so the check also applies when a program is removed or an
AF_XDP zero-copy pool is disabled. gve has no ndo_change_mtu, so the
MTU can be raised past the XDP limit while a program is attached. From
then on every removal fails with -EOPNOTSUPP.

The core does not expect a removal to fail. With a netlink attach the
program cannot be removed until the MTU is lowered again:

  # ethtool -L eth0 rx 1 tx 1
  # ip link set dev eth0 mtu 1460
  # ip link set dev eth0 xdp obj xdp_pass.o sec xdp
  # ip link set dev eth0 mtu 4000
  # ip link set dev eth0 xdp off
  Error: gve: XDP is not supported for mtu 4000.

With a bpf_link the release path ignores the error. The core warns and
drops its reference while the driver keeps running the program:

  WARNING: net/core/dev.c:10824 at bpf_xdp_link_release+0x194/0x1a0, CPU#0: xdp-hold/1293

After that no program is listed on the device, but the driver still
runs it on received packets and it stays loaded.

Only run the check when a program is installed or a pool is enabled.
Installing at an unsupported MTU is still refused.

Reproduced on gVNIC in GQI-QPL mode (GCE n2-standard-4) on net at
commit ef3e21c61baa ("net/tcp-ao: fix reset key lookup for IPv4
segments on IPv6 listeners") with reproduce.sh at the Link below, on an
unmodified kernel and without error injection; the output above is from
that kernel. The script runs the equivalent of the commands above with
its own XDP program, and the bpf_link case with a small loader. On the
patched kernel both removals succeed, there is no warning, the program
stops processing packets, and a new attach at MTU 4000 is still refused.
gve_xdp() and the check are shared by the two queue formats that support
XDP. On DQO-RDA (c3-standard-4, HW-GRO off, 2K RX buffers) the
unmodified kernel fails in the same way and the patched kernel does not.
Unloading gve there with the program attached at MTU 4000 hits the
WARN_ON() in dev_xdp_uninstall() on the unmodified kernel and gives no
warning on the patched kernel.

drivers/net/queues.py passes on the patched kernel; drivers/net/xdp.py
was not run, it needs a second host.

The AF_XDP pool disable path was tested on a second n2-standard-4 VM
(GQI-QPL, network MTU 3000), because gve only enables a zero-copy
pool when one UMEM frame holds the device's maximum MTU. A zero-copy
socket was bound at MTU 1460 with no program attached, the MTU raised
to 3000 and the socket closed. The unmodified kernel logs:

  Failed to disable zero-copy!
  WARNING: net/xdp/xsk_buff_pool.c:160 at xp_disable_drv_zc+0xa7/0xd0, CPU#3: kworker/3:1/64

After the warning the core frees the pool anyway, while gve still has
it DMA-mapped and, if a program is attached, its queues still point at
it. That last case was found by reading the code and not reproduced.

On the patched kernel the pool is disabled and there is no warning.
The same warning appears at an unchanged MTU when the queue counts are
raised while the pool is bound, which gve allows when no program is
attached; on the patched kernel it does not.

This bug was found and fixed with the help of an AI coding assistant
over an interactive session; it read the driver and the XDP core, and
ran the tests above.

Link: https://github.com/AmaanC/sticky-xdp
Fixes: 75eaae158b1b ("gve: Add XDP DROP and TX support for GQI-QPL format")
Fixes: fd8e40321a12 ("gve: Add AF_XDP zero-copy support for GQI-QPL format")
Cc: stable@vger.kernel.org
Signed-off-by: Amaan Cheval <amaan.cheval@gmail.com>
---
 drivers/net/ethernet/google/gve/gve_main.c | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/google/gve/gve_main.c b/drivers/net/ethernet/google/gve/gve_main.c
index 35cf0f06a0f2..5156259232b2 100644
--- a/drivers/net/ethernet/google/gve/gve_main.c
+++ b/drivers/net/ethernet/google/gve/gve_main.c
@@ -1852,17 +1852,27 @@ static int gve_xdp(struct net_device *dev, struct netdev_bpf *xdp)
 	struct gve_priv *priv = netdev_priv(dev);
 	int err;
 
-	err = gve_verify_xdp_configuration(dev, xdp->extack);
-	if (err)
-		return err;
 	switch (xdp->command) {
 	case XDP_SETUP_PROG:
+		/* Removing a program must not depend on the configuration
+		 * still being valid for XDP: the core does not expect an
+		 * uninstall to fail.
+		 */
+		if (xdp->prog) {
+			err = gve_verify_xdp_configuration(dev, xdp->extack);
+			if (err)
+				return err;
+		}
 		return gve_set_xdp(priv, xdp->prog, xdp->extack);
 	case XDP_SETUP_XSK_POOL:
-		if (xdp->xsk.pool)
-			return gve_xsk_pool_enable(dev, xdp->xsk.pool, xdp->xsk.queue_id);
-		else
+		if (!xdp->xsk.pool)
 			return gve_xsk_pool_disable(dev, xdp->xsk.queue_id);
+
+		err = gve_verify_xdp_configuration(dev, xdp->extack);
+		if (err)
+			return err;
+		return gve_xsk_pool_enable(dev, xdp->xsk.pool,
+					   xdp->xsk.queue_id);
 	default:
 		return -EINVAL;
 	}
-- 
2.47.3

