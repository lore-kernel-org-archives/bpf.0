Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798384435;
	b=5dJq6YdgxdaEjxqQJKBJb6LctRtpgGj62Bki7jnErPGCtVD4KGcwq/bE+qrYYtfBBFJR
	 W9BoXwJ9LSQEyxa54NiBj7HWURPk5ZBZSPzFurt8iAnvz7uNrUCwM2xjZDbC2iCvFvbSc
	 Trlzsv3fieGvQbV4SCShET63UcLnnaqSQCvM7Ujf1ay2+8v72X/As2h5H9wi3HBkftnUm
	 EQSbPCxQ3gBA3jW8XG9Ec88jITHIh534txKgsefpcyCboU1ys81wOG0CpP6UtXFFA+CQO
	 lMMs45UXkRQ2XnkAB/jO0cR0RoTZdoPgJV1+e6+dLD7p871N/gDTDaRRtTSMjk+V5Yw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384435;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VjGIxtLfibwlltlpgGCiCrgzJvdcFSWXCrdcE0jSHxs=;
	b=xNCKGAcQrOv2kBaliy+WnD1ZYduaZGjBz1vpDDCdSCXpI2PWSD7rUIVd9HwxP/Toj+VK
	 8hDwoiuNO+XTzg6q/YcEcbdzCP7P+JWuPXx6CTKN4L9RSdzYyMz5b/kgt+0KvrsS/xVcF
	 jM7iNOIlEuYI5oJH/PfCgEEyMDnWog57T6YeDrMmZXI+pKhNQ12fRJPsIcmKufWialjEM
	 7StsI4HpPrbLJ8XjTHysNemSU+WCXo8QjeTk+T8xZnryk5pQCa9CtWtlgUr8hZ71OmMaa
	 W3sGa4A8xaMY458WWdNObai63Kyum1SjUOISC6bySWLc1Ig9amT/5Mw1o579bMUJQ/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDloh9DB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8008A606A31A;
	Sun, 27 Dec 2026 15:13:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDloh9DB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798384435;
	b=wlZQXmsPIJh7Gj48tvFiPCoVutDdAmdEJEjsAN2gyRzqvN+FcVf95WbIb5I0F/9+zOPh
	 inGSrxSvrnyqRGsoddk9q2LKgOBj3WcK63tigBqWTcM1Huteitm++4vTy3c7PKa+Sdf2x
	 nrveErcbrZs2MmU8uIVsKZOD0HHkHgRmz7FzGw8PJVqg609gNnp3E0G2XGErxT8SFtvCE
	 KSUHJNquqdxT16jMASp2Wvjbkg1ing5iHLuQQXqm5WJbSg1BVpeApUCs5iJ1zzswHFljs
	 GtEQde8XLHM1JlBxqKOgPmFBFd+bnw9p6amciuy3AMuQmhHdV51l1hrZptJRr4AxT0Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798384435;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VjGIxtLfibwlltlpgGCiCrgzJvdcFSWXCrdcE0jSHxs=;
	b=gqWhp5A5/3a7DuJPlXYVY/LKlDir3+pI1B6BqGz//HTaHuZs6Oq3F0fspnw0G4BpXQDV
	 PhOu91NbN+wHL7lKvXktJWGfHMSesHwsU01QwBzl29hC6WDel5cIX6re0gPolg8yazCdX
	 tSHAUG/YEh1P9mGMrP7XgFOT5Lq+6R05i1272kyl4mLUkT6wP1jsxU1xaKNSTEqHNt+DY
	 4Ef/ibmkvkVNQpm6NhqENboceX5zuJ7kpn20VGW/0YhbK3y0tAlxze71jSzOt407TWPUU
	 9UUMVcCI6PRz0iLgf580XsYFbzh/Zbsd5oGeTamlMySoZk/UTKVUSo+GhZqwyGw2yNw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 850921F000D9;
	Sun, 27 Dec 2026 15:13:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798384435;
	bh=VjGIxtLfibwlltlpgGCiCrgzJvdcFSWXCrdcE0jSHxs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=MDloh9DBvUJRL4H/B6OlpSa84WqMdrsQLfEWziWfdKO3w+Q4lqjKov56/06xLtoQo
	 IINZ7GK9pTETYL9w1AAtwIeu9nLHeeyKJclm5HZE9ypJ714yV9V4P2lixt5TcetCNr
	 kfkk859yI01MyOovHcklivXLKHVOCibwAFGx5MWqvVuR8xFt5Z771GPlB4ulGkad78
	 I1unvpRS0YJySsrnovLrfvyxkcHjGtyj4SEPsDemZmAko4Qg8XlooCIqYH/UrFxGYH
	 SBIuaP7gpeMGHnlY0wmDR82Dq221AX3wesIU6e0CzMEFSNVIw91b00x+QRouQ9XVyc
	 0KvJbGlNs0bJA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 097D6580D4;
	Sun, 27 Dec 2026 15:13:54 +0000 (UTC)
From: Egor Demkin via B4 Relay <devnull+proshkapro25.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 18:13:52 +0300
Subject: [PATCH iwl-next] ice: Hoist synchronize_rcu() out of XDP ring loop
 in ice_destroy_xdp_rings()
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-perf-ice-hoist-synchronize-rcu-v1-1-33077c985af8@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWN0QrCMAwAf2Xk2YCrWIu/Ij5sWWYj0o2km9Oxf
 7fq43Fwt4KxChucqxWUZzEZUoF6VwHFJt0YpSsMbu987dwJR9YehRjjIJbRXomiDknejEoTtp0
 /UPDNkUKAEhmVe1l+gwvI84GJlwzXv7GpvTPlbx+27QOAtZ5BjAAAAA==
X-Change-ID: 20261227-perf-ice-hoist-synchronize-rcu-bd63c86a5c88
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Jacob Keller <jacob.e.keller@intel.com>, 
 Alexander Lobakin <aleksander.lobakin@intel.com>, 
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 bpf@vger.kernel.org, Egor Demkin <proshkapro25@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798384433; l=2359;
 i=proshkapro25@gmail.com; s=default; h=from:subject:message-id;
 bh=Wu29Jl1YipknRyG+AY95NXRVamQ+Nk6LgmhwuS5/T8s=;
 b=elP8ea0dimDhr4olqbmbBB07LnpK0c2cPDU4w6+4SjlhieGWvvubdCNQOQ+y2sS6YRSB/xQdv
 uULihMCw/q9DqJ+itOnXpFwv0FaE8db7iL2qQXh7o/nzUEmFRBqzb3l
X-Developer-Key: i=proshkapro25@gmail.com; a=ed25519;
 pk=lPvmeHvlHeXJlyelj/bUyf9EGXhEGGv1OIf1eEnVyME=
X-Endpoint-Received: by B4 Relay for proshkapro25@gmail.com/default with
 auth_id=2012
X-Original-From: Egor Demkin <proshkapro25@gmail.com>
Reply-To: proshkapro25@gmail.com
Content-Transfer-Encoding: 7bit

From: Egor Demkin <proshkapro25@gmail.com>

In ice_destroy_xdp_rings(), synchronize_rcu() is called inside the
`ice_for_each_xdp_txq(vsi, i)` loop for every XDP Tx ring whose
descriptors are allocated.

On systems with many CPUs/queues (e.g. 128+ queues on E810 servers),
this executes `vsi->num_xdp_txq` sequential RCU grace periods instead
of one, causing multi-second stalls during XDP detach or VSI teardown.

ICE_VSI_DOWN is already set prior to calling ice_destroy_xdp_rings(),
and both ice_xdp_xmit() and ice_xsk_wakeup() check ICE_VSI_DOWN before
accessing XDP rings. Waiting for a single RCU grace period before the
loop is therefore sufficient to ensure all in-progress RCU readers
across all XDP queues have completed before any ring is freed.

Fixes: f9124c68f05f ("ice: synchronize_rcu() when terminating rings")
Signed-off-by: Egor Demkin <proshkapro25@gmail.com>
---
Testing & Tooling Disclosure (Documentation/process/generated-content.rst):
- Detected via a Python static scan for synchronize_rcu() calls inside
  loops, followed by AI-assisted caller review and patch drafting
  (Gemini), against commit a79543c10b20.
- Compile-tested on x86_64 with `make W=1 drivers/net/ethernet/intel/ice/ice_main.o`
  (0 warnings) and checked with `scripts/checkpatch.pl --strict` (0 issues).
- Not runtime-tested on ice hardware.
---
 drivers/net/ethernet/intel/ice/ice_main.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
index 4124a18e9..b30eff2ae 100644
--- a/drivers/net/ethernet/intel/ice/ice_main.c
+++ b/drivers/net/ethernet/intel/ice/ice_main.c
@@ -2812,12 +2812,12 @@ int ice_destroy_xdp_rings(struct ice_vsi *vsi, enum ice_xdp_cfg cfg_type)
 	}
 	mutex_unlock(&pf->avail_q_mutex);
 
+	synchronize_rcu();
+
 	ice_for_each_xdp_txq(vsi, i)
 		if (vsi->xdp_rings[i]) {
-			if (vsi->xdp_rings[i]->desc) {
-				synchronize_rcu();
+			if (vsi->xdp_rings[i]->desc)
 				ice_free_tx_ring(vsi->xdp_rings[i]);
-			}
 			kfree_rcu(vsi->xdp_rings[i]->ring_stats, rcu);
 			vsi->xdp_rings[i]->ring_stats = NULL;
 			kfree_rcu(vsi->xdp_rings[i], rcu);

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261227-perf-ice-hoist-synchronize-rcu-bd63c86a5c88

Best regards,
--  
Egor Demkin <proshkapro25@gmail.com>


