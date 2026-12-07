Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677180;
	b=wQAUI0YUuYgjYdlAMo3CC5Hf2Gxh8U52/kmiUowfhN+e6JrbKc4cBTHceVvFBedhbF/3
	 5buiyyPQVU19V5I/YhwXtwj1lzKjHgxuvq2LmtyK5H3tnyhoZTe2vz+4jRYe/9KKO/37d
	 dWO7vTdZoNThDrhqiVxvqPBQBS0mPN4wCjzRamBz47W+dbq+xKiWPAO4D/E94/igNgeEB
	 CjnvVOE/XoFSyLjejMxeX+G3A2HvkyrkyjUYuGwaGWtv3bni7S+RJiGkXnMdQp32XibSE
	 ac4/M4V+YMHBizZ6y0DkmZd5qsmXRtTGhRNJS42qMZ/s7aTMX7lk1mRwhKFBImt08Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kq+ZnUNpSUWZloKuoQaYJQ49YFUzKB4bIyG95FtOuTg=;
	b=NW2vTecsK6EB0dEJOnc+tzD2wQvDUWwsVg0FC87otGFQn0dqwcUt51sLiGi3dbfgf4u+
	 Vn4rEtEfVgOWnYjGRNdZgd3AX+r5u0WnpO05D2iCAfY495wX/zhGDR4asoAPfkY65J8fo
	 upYZeNGzDP6RDmSibe+RRWQnLSqAzzf3XwBVxxm2zOlbVsZYTMmZ6acMVnCMVIeVwwwki
	 gFeggGh0Bgs+LvKGIMQVKD4MMsRJMOeIrAfjAaOS6yGHLDtqPjxGrUbkLAgP1Zw2MELAO
	 XEGzXeD6Y6C903HGgFQwVSXKaBQAMuJWWZF6g72xYOVBZrimVlKUmDD07HYQsMzJctQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QBlhr1OZ;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7A74606A336
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 20:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7A74606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QBlhr1OZ
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cded697ba49so36607a12.1
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 12:59:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677179; x=1797281979; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kq+ZnUNpSUWZloKuoQaYJQ49YFUzKB4bIyG95FtOuTg=;
        b=QBlhr1OZvn38cNGF4TbUTCtGpGeX6n2C0CJ6VdX9uUVgfklmD2uBwjaWMvlxXH0jrH
         8hwi49ZAOFYCuifmwTYyq+shb9ew4NV/soZtKeoAZXW/gliq91c4KqqvfPYtheZZT/Jo
         K8DRJ7/uNRo8dzQpI97yLr/q8+7X0jI+4Q8M615j5RNP8IEquOibwIiQpwCAIRH4k9VC
         qFf61Ybo6ZRfwBJfMEI2IV3w1UZnc5PuHcf8g2uqFiZGZpiIVl5lDAjWh94WkbIjA0FQ
         O2lKG7wwCcOa2RLe9pqqMZYH5SL5iQxzjXx5h2p2blYH8hGhuKFLSNKbbRKdsGCuBqol
         wyvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677179; x=1797281979;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kq+ZnUNpSUWZloKuoQaYJQ49YFUzKB4bIyG95FtOuTg=;
        b=De7ojVyLr+XutgfppkSBCwqLUl91fheJ7VxpIRQXs7HLrWMUN2ZzMzdqlwrrffaUWn
         i3A8z71MFePCSVB2ee+SmQRgtUU/WS83pG9a9Y6P9lynpMzCz0i1FQYLK2qiqi4BAeK+
         EFsfLUxgRkG0d8tw8mhy08jRBR0YiRJGbDSpKUszIRkjFzQDwowlnhfPgPpUWHKZVNOI
         CiTVeX9oZxzVaEGLjKcPpj2XX4Kd2+GMbuaimInfUjHZpX2j3XnUR4opGdP5NWGTioUT
         dFR0z9QabB1TMXydTZXEey3Xqc+gdH8WHyg09OCZx/5DV/arT8Efy9YcSlNR7fh4ueDq
         EKyA==
X-Gm-Message-State: AB4q+uE9LolYX1MflwmKRG8wTWROgneshZI68Cq7NLRrZPHrZnviN0lr
	Mj9lmFXYLgURe12xxfEE86iwtbCor+1O9qrXAkog4cMuZclm21gWAFV01jYhVA==
X-Gm-Gg: AZFdTZdHG7YwuO97Cl1HBbwQPQIvgL03EbO8q1Daf/YJpQYFa6IIJQlF0Zy8xCFuxWF
	xX7/mhkIBJmIJANNEiXzNVviAVvewJfn9QVHC2HjhYpOz+wFYihKByKdO1P/uESBlfjd1yv3W5g
	eOucDDuS62K+GOvlY+/WDnSStvRc4OiBTPasPbvEtv5RBHVfeSyxvxwR5+PSh6ZD3bIR3aiEVKl
	P7y1cL7w1yTDF6M8CEIm0a7JHTCO59B7HqgE0b+uk9scA6imf4BaM8m/VwBnQULe7Nbl0AZs+DG
	xn8HkLLq/y4M9PLjK7CZx2Sij57i9AMMR2HRbga/eiwtVFB6iBUJdrMC4x1JQpH5C7J/9Dv9Htx
	Iry8iX5W6ltwlxpN8xrLC8ZE+w5SyX2vtA/8LB2Awr+KxvLjLrKDREfKPE/qiGEqbpIU0Btz5CI
	deuYtWi3JTkqE99eGVUkhwNJ8AqZUzzMyAxVy0gaFwK4c1GnnxmwHQnB4HUvbmsCmhLmnav/5lr
	6QK8tGsdgtOs5P0tvWFZIsV0JEMBpCh3rChp7j0FK+5wHum+k3+6SV5b3YHpLbLXXPDPyA+qrlF
	iq730fLKdf5Iuz8XtlziHFtdf/0sPjKLVJ+w3GknjpC3fq0hTBEGQFbrMPNsu3OqIw3Hr6/jUvf
	gVMIzOYM6OqZu7/m45ykAcwg3jITYL9DPNUD7ZFa/sWotIzram8zUSH0ho1y3eExgSQzUHliWBV
	QOp5vHa5O5cZCaDaeyA8U=
X-Received: by 2002:a17:90b:5843:b0:3b5:5c8a:985e with SMTP id 98e67ed59e1d1-3b5e06f13ecmr10345798a91.63.1796677179090;
        Mon, 07 Dec 2026 12:59:39 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd402e7sm835658a91.10.2026.12.07.12.59.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:59:38 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: netdev@vger.kernel.org,
	linux-pci@vger.kernel.org,
	iommu@lists.linux.dev,
	torvalds@linux-foundation.org,
	gregkh@linuxfoundation.org,
	kuba@kernel.org,
	bhelgaas@google.com,
	robin.murphy@arm.com,
	saeedm@nvidia.com,
	leonro@nvidia.com,
	tariqt@nvidia.com,
	mbloch@nvidia.com
Subject: [PATCH bpf-next 04/12] net: bpf_nic: Add the PCI driver
Date: Mon,  7 Dec 2026 20:58:50 +0000
Message-ID: <20261207205900.4033348-5-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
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

From: Alexei Starovoitov <ast@kernel.org>

After a bug in a BPF driver the state of the card is unknown. So a driver
always starts on a card that was just reset:

  attach ------------------+
  update ------------------+        bpf_nic_reset_prepare()
  op failed ---------------+          close(), remove()
  op was cancelled --------+-->     reset of the PCI function
  tx timeout --------------+        bpf_nic_reset_done()
  resume from suspend -----+          unmap all DMA
  PCIe error --------------+          probe(), open(), configure()

There is only this one path. If the driver keeps failing, the pause
between restarts doubles from 1 to 30 seconds.

Add the PCI driver. It owns BAR 0 and the MSI-X vectors. It has no table
of devices, and binds through driver_override.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 drivers/net/bpf_nic/Makefile |   1 +
 drivers/net/bpf_nic/nic.h    |  12 ++
 drivers/net/bpf_nic/pci.c    | 336 +++++++++++++++++++++++++++++++++++
 3 files changed, 349 insertions(+)
 create mode 100644 drivers/net/bpf_nic/pci.c

diff --git a/drivers/net/bpf_nic/Makefile b/drivers/net/bpf_nic/Makefile
index 5751ef7d6cf3..a8bd90611339 100644
--- a/drivers/net/bpf_nic/Makefile
+++ b/drivers/net/bpf_nic/Makefile
@@ -2,3 +2,4 @@
 obj-$(CONFIG_BPF_NIC) += bpf_nic.o
 bpf_nic-y := dma.o
 bpf_nic-y += netdev.o txrx.o
+bpf_nic-y += pci.o
diff --git a/drivers/net/bpf_nic/nic.h b/drivers/net/bpf_nic/nic.h
index ed1c4cb081b2..86cf0fcacba5 100644
--- a/drivers/net/bpf_nic/nic.h
+++ b/drivers/net/bpf_nic/nic.h
@@ -53,10 +53,15 @@ struct bpf_nic_queue {
 struct bpf_nic {
 	struct net_device *dev;
 	struct pci_dev *pdev;
+	void __iomem *regs;
 
 	/* Under the device lock. @ops changes while the driver is halted */
 	const struct bpf_nic_ops *ops;
+	const struct bpf_link *link;
 	bool probed;
+	bool suspended;			/* a reset does not start the driver */
+	unsigned long restarted;	/* jiffies of the last restart */
+	unsigned long pause;		/* shortest time to the next one */
 
 	/* The device needs a reset. Any context can set this */
 	bool failed;
@@ -77,6 +82,13 @@ struct bpf_nic {
 	struct bpf_nic_queue queues[];
 };
 
+/* pci.c */
+extern struct pci_driver bpf_nic_pci_driver;
+int bpf_nic_attach(struct pci_dev *pdev, const struct bpf_nic_ops *ops,
+		   const struct bpf_link *link);
+int bpf_nic_replace(struct bpf_nic *nic, const struct bpf_nic_ops *ops);
+void bpf_nic_detach(struct bpf_nic *nic);
+
 /* dma.c */
 int bpf_nic_check_isolation(struct pci_dev *pdev);
 long bpf_nic_arena_offset(struct bpf_prog_aux *aux, void *mem, u32 len);
diff --git a/drivers/net/bpf_nic/pci.c b/drivers/net/bpf_nic/pci.c
new file mode 100644
index 000000000000..2a3cae17ca52
--- /dev/null
+++ b/drivers/net/bpf_nic/pci.c
@@ -0,0 +1,336 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * The PCI driver. It has no ID table and binds through driver_override.
+ *
+ * A BPF driver always starts on a device that was just reset, so all starts
+ * take one path:
+ *
+ *   attach:  bpf_nic_attach() ---+
+ *   update:  bpf_nic_replace() --+--> bpf_nic_reset() --+
+ *   error:   bpf_nic_restart() --+                      |
+ *                                                       v
+ *   reset by a user in sysfs -----> the PCI core resets the device:
+ *
+ *                                   bpf_nic_reset_prepare()
+ *                                     ops->close(), ops->remove()
+ *                                   the reset, which stops all DMA
+ *                                   bpf_nic_reset_done()
+ *                                     unmap the arena
+ *                                     ops->probe()
+ *                                     if the netdev is up:
+ *                                       ops->open(), ops->configure()
+ */
+#include <linux/delay.h>
+#include <linux/interrupt.h>
+
+#include "nic.h"
+
+#define BPF_NIC_MAX_PAUSE	(30 * HZ)
+
+static bool bpf_nic_can_start(struct bpf_nic *nic)
+{
+	return !nic->suspended && pci_device_is_present(nic->pdev);
+}
+
+static void bpf_nic_reset_prepare(struct pci_dev *pdev)
+{
+	struct bpf_nic *nic = pci_get_drvdata(pdev);
+	u16 cmd;
+
+	if (nic)
+		bpf_nic_halt(nic);
+
+	/*
+	 * The PCI core saves config space after this, and restores it after the
+	 * reset. If the device has lost its config space, restore it first.
+	 */
+	pci_read_config_word(pdev, PCI_COMMAND, &cmd);
+	if (!(cmd & PCI_COMMAND_MEMORY))
+		pci_restore_state(pdev);
+	pci_clear_master(pdev);
+}
+
+static void bpf_nic_reset_done(struct pci_dev *pdev)
+{
+	struct bpf_nic *nic = pci_get_drvdata(pdev);
+
+	if (!nic)
+		return;
+
+	bpf_nic_dma_unmap_all(nic);
+	if (!bpf_nic_can_start(nic))
+		return;
+	pci_set_master(pdev);
+	bpf_nic_start(nic);
+}
+
+/* The caller holds the device lock */
+static int bpf_nic_reset(struct bpf_nic *nic)
+{
+	int err;
+
+	pci_cfg_access_lock(nic->pdev);
+	err = pci_reset_function_locked(nic->pdev);
+	pci_cfg_access_unlock(nic->pdev);
+	if (err)
+		return err;
+	return READ_ONCE(nic->failed) ? -EIO : 0;
+}
+
+/* A driver that keeps failing waits longer each time */
+static void bpf_nic_restart(struct bpf_nic *nic)
+{
+	unsigned long since = jiffies - nic->restarted;
+
+	if (!READ_ONCE(nic->failed) || since < nic->pause ||
+	    !bpf_nic_can_start(nic))
+		return;
+
+	if (since > 2 * BPF_NIC_MAX_PAUSE)
+		nic->pause = 0;
+	nic->pause = clamp(2 * nic->pause, HZ, BPF_NIC_MAX_PAUSE);
+	bpf_nic_reset(nic);
+	nic->restarted = jiffies;
+}
+
+static void bpf_nic_work(struct work_struct *work)
+{
+	struct bpf_nic *nic = container_of(work, struct bpf_nic, work.work);
+
+	bpf_nic_service(nic);
+
+	/* Only try: whoever holds the device lock may wait for this work */
+	if (READ_ONCE(nic->failed) && device_trylock(&nic->pdev->dev)) {
+		bpf_nic_restart(nic);
+		device_unlock(&nic->pdev->dev);
+	}
+
+	/* A storm of interrupts must not tie the worker to this CPU */
+	fsleep(USEC_PER_MSEC);
+	queue_delayed_work(system_dfl_long_wq, &nic->work, HZ);
+}
+
+static irqreturn_t bpf_nic_service_irq(int irq, void *data)
+{
+	struct bpf_nic *nic = data;
+
+	mod_delayed_work(system_dfl_long_wq, &nic->work, 0);
+	return IRQ_HANDLED;
+}
+
+static irqreturn_t bpf_nic_queue_irq(int irq, void *napi)
+{
+	napi_schedule_irqoff(napi);
+	return IRQ_HANDLED;
+}
+
+static void bpf_nic_free_irqs(struct bpf_nic *nic, u32 queues)
+{
+	u32 i;
+
+	for (i = 0; i < nic->dev->num_tx_queues; i++)
+		netif_napi_set_irq(&nic->queues[i].napi, -1);
+	for (i = 0; i < queues; i++)
+		pci_free_irq(nic->pdev, i + 1, &nic->queues[i].napi);
+	pci_free_irq(nic->pdev, 0, nic);
+	disable_delayed_work_sync(&nic->work);
+}
+
+static int bpf_nic_request_irqs(struct bpf_nic *nic)
+{
+	struct pci_dev *pdev = nic->pdev;
+	int err;
+	u32 i;
+
+	err = pci_request_irq(pdev, 0, bpf_nic_service_irq, NULL, nic,
+			      "bpf_nic@%s", pci_name(pdev));
+	if (err)
+		return err;
+
+	for (i = 0; i < nic->dev->num_tx_queues; i++) {
+		err = pci_request_irq(pdev, i + 1, bpf_nic_queue_irq, NULL,
+				      &nic->queues[i].napi, "bpf_nic%u@%s", i,
+				      pci_name(pdev));
+		if (err) {
+			bpf_nic_free_irqs(nic, i);
+			return err;
+		}
+	}
+	return 0;
+}
+
+int bpf_nic_attach(struct pci_dev *pdev, const struct bpf_nic_ops *ops,
+		   const struct bpf_link *link)
+{
+	struct bpf_nic *nic;
+	int vectors, err;
+
+	vectors = 1 + min(netif_get_num_default_rss_queues(),
+			  BPF_NIC_MAX_QUEUES);
+	vectors = pci_alloc_irq_vectors(pdev, 2, vectors, PCI_IRQ_MSIX);
+	if (vectors < 0)
+		return vectors;
+
+	err = -ENOMEM;
+	nic = bpf_nic_alloc(pdev, vectors - 1);
+	if (!nic)
+		goto err_free_vectors;
+	nic->ops = ops;
+	nic->link = link;
+	INIT_DELAYED_WORK(&nic->work, bpf_nic_work);
+
+	nic->regs = pci_ioremap_bar(pdev, 0);
+	if (!nic->regs)
+		goto err_free_netdev;
+	if (!dma_iova_try_alloc(&pdev->dev, &nic->iova, 0, SZ_4G))
+		goto err_unmap_regs;
+	err = bpf_nic_request_irqs(nic);
+	if (err)
+		goto err_free_iova;
+
+	pci_set_drvdata(pdev, nic);
+	err = bpf_nic_reset(nic);
+	if (!err)
+		err = netif_set_real_num_queues(nic->dev, nic->nr_queues,
+						nic->nr_queues);
+	if (!err)
+		err = register_netdev(nic->dev);
+	if (err) {
+		bpf_nic_detach(nic);
+		return err;
+	}
+	queue_delayed_work(system_dfl_long_wq, &nic->work, HZ);
+	return 0;
+
+err_free_iova:
+	dma_iova_free(&pdev->dev, &nic->iova);
+err_unmap_regs:
+	iounmap(nic->regs);
+err_free_netdev:
+	free_netdev(nic->dev);
+err_free_vectors:
+	pci_free_irq_vectors(pdev);
+	return err;
+}
+
+int bpf_nic_replace(struct bpf_nic *nic, const struct bpf_nic_ops *ops)
+{
+	bpf_nic_halt(nic);
+	nic->ops = ops;
+	nic->pause = 0;
+	return bpf_nic_reset(nic);
+}
+
+void bpf_nic_detach(struct bpf_nic *nic)
+{
+	struct pci_dev *pdev = nic->pdev;
+
+	bpf_nic_halt(nic);
+	if (nic->dev->reg_state == NETREG_REGISTERED)
+		unregister_netdev(nic->dev);
+
+	/* Leave no DMA running for the next driver of the device */
+	nic->suspended = true;
+	bpf_nic_reset(nic);
+	pci_clear_master(pdev);
+	bpf_nic_dma_unmap_all(nic);
+	pci_set_drvdata(pdev, NULL);
+
+	bpf_nic_free_irqs(nic, nic->dev->num_tx_queues);
+	dma_iova_free(&pdev->dev, &nic->iova);
+	iounmap(nic->regs);
+	free_netdev(nic->dev);
+	pci_free_irq_vectors(pdev);
+}
+
+static int bpf_nic_probe(struct pci_dev *pdev, const struct pci_device_id *id)
+{
+	int err;
+
+	err = bpf_nic_check_isolation(pdev);
+	if (err)
+		return err;
+	err = pcim_request_all_regions(pdev, "bpf_nic");
+	if (err)
+		return err;
+	err = pci_enable_device(pdev);
+	if (err)
+		return err;
+	pci_save_state(pdev);
+	dma_set_mask(&pdev->dev, DMA_BIT_MASK(48));
+	return 0;
+}
+
+static void bpf_nic_remove(struct pci_dev *pdev)
+{
+	struct bpf_nic *nic = pci_get_drvdata(pdev);
+
+	if (nic)
+		bpf_nic_detach(nic);
+	pci_disable_device(pdev);
+}
+
+static int bpf_nic_suspend(struct device *dev)
+{
+	struct bpf_nic *nic = dev_get_drvdata(dev);
+
+	if (nic)
+		nic->suspended = true;
+	bpf_nic_reset_prepare(to_pci_dev(dev));
+	return 0;
+}
+
+/* bpf_nic_suspend() has set @failed, so bpf_nic_work() restarts the driver */
+static int bpf_nic_resume(struct device *dev)
+{
+	struct bpf_nic *nic = dev_get_drvdata(dev);
+
+	if (nic)
+		nic->suspended = false;
+	return 0;
+}
+
+static void bpf_nic_shutdown(struct pci_dev *pdev)
+{
+	bpf_nic_suspend(&pdev->dev);
+}
+
+static pci_ers_result_t bpf_nic_error_detected(struct pci_dev *pdev,
+					       pci_channel_state_t state)
+{
+	bpf_nic_suspend(&pdev->dev);
+	if (state != pci_channel_io_perm_failure)
+		return PCI_ERS_RESULT_CAN_RECOVER;
+
+	/*
+	 * The PCI core does not call resume() after this. But another device
+	 * can be the one that failed, so let bpf_nic_work() try a restart.
+	 */
+	bpf_nic_resume(&pdev->dev);
+	return PCI_ERS_RESULT_DISCONNECT;
+}
+
+static void bpf_nic_error_resume(struct pci_dev *pdev)
+{
+	pci_restore_state(pdev);
+	bpf_nic_resume(&pdev->dev);
+}
+
+static const struct pci_error_handlers bpf_nic_err_handler = {
+	.error_detected	= bpf_nic_error_detected,
+	.resume		= bpf_nic_error_resume,
+	.reset_prepare	= bpf_nic_reset_prepare,
+	.reset_done	= bpf_nic_reset_done,
+};
+
+static DEFINE_SIMPLE_DEV_PM_OPS(bpf_nic_pm, bpf_nic_suspend, bpf_nic_resume);
+
+struct pci_driver bpf_nic_pci_driver = {
+	.name		= "bpf_nic",
+	.probe		= bpf_nic_probe,
+	.remove		= bpf_nic_remove,
+	.shutdown	= bpf_nic_shutdown,
+	.err_handler	= &bpf_nic_err_handler,
+	.driver.pm	= pm_sleep_ptr(&bpf_nic_pm),
+};
+builtin_pci_driver(bpf_nic_pci_driver);
