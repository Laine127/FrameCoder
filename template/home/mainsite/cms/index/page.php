<!DOCTYPE html>
<html lang="zh-cn">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, minimum-scale=1">
    <title><?php echo $content['title'] ?>| <?php echo $siteinfo['title'] ?></title>
    <meta name="theme-color" content="#088178">
    <meta name="description"
        content="<?php echo $content['desc'] ?>">
    <?php include $templatepath . 'head.php' ?>

</head>

<body>

    <div class="cr-wrapper">
        <?php include $templatepath . 'header.php' ?>

        <div class="page-breadcrumb">
            <div class="container">
                <div class="row">
                    <div class="col-lg-12 my-auto">
                        <div class="text-wrap">
                            <h1><?php echo $content['title']; ?></h1>
                            <h2><?php echo $content['desc']; ?>
                            </h2>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="page-wrapper">
            <div class="container">
                <?php echo $content['content']; ?>
            </div>
        </div>

        <?php include $templatepath . 'footer.php' ?>

    </div>

    <?php include $templatepath . 'foot.php' ?>


</body>

</html>